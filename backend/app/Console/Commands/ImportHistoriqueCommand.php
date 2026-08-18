<?php

declare(strict_types=1);

namespace App\Console\Commands;

use App\Domain\Catalog\Models\Category;
use App\Domain\Catalog\Models\Product;
use App\Domain\Catalog\Models\Unit;
use App\Domain\Customers\Models\Customer;
use App\Domain\Warehouses\Models\Warehouse;
use App\Models\User;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use RuntimeException;

/**
 * Import du réel AFLA CONFIANCE : purge des données de test puis reprise
 * de l'historique 2026 — fournisseurs (registre TVA), clients et factures
 * de vente (classeurs Excel officiels).
 *
 * Les ventes sont insérées directement (pas de mouvement de stock : c'est
 * de l'historique, la marchandise est déjà partie) avec statut confirmé et
 * réglées intégralement — l'encours clients repart de zéro.
 *
 *   php artisan afla:import-historique          # purge + import
 *   php artisan afla:import-historique --sans-purge
 */
final class ImportHistoriqueCommand extends Command
{
    protected $signature = 'afla:import-historique {--sans-purge : Ne pas vider les données de test}';

    protected $description = 'Purge les données de test et importe fournisseurs, clients et factures historiques';

    /** Tables transactionnelles vidées avant l\'import (l\'ordre suit les FK). */
    private const PURGE = [
        'sale_lines', 'sales', 'customer_ledger_entries', 'payments', 'cheques',
        'goods_receipt_lines', 'goods_receipts', 'supplier_payments',
        'purchase_order_lines', 'purchase_orders',
        'transfer_lines', 'transfers', 'inventory_lines', 'inventories',
        'stock_movements', 'stocks', 'cash_sessions', 'bank_transactions',
        'product_supplier', 'supplier_contacts', 'customers', 'suppliers',
    ];

    private const UNITS = [
        'unité' => ['pcs', 'Pièce'], 'unite' => ['pcs', 'Pièce'], '' => ['pcs', 'Pièce'],
        'kg' => ['kg', 'Kilogramme'], 'm3' => ['m3', 'Mètre cube'], 'l' => ['l', 'Litre'],
        'paq' => ['paq', 'Paquet'], 'rlx' => ['rlx', 'Rouleau'], 'ens' => ['ens', 'Ensemble'],
        'm2' => ['m2', 'Mètre carré'], 'ml' => ['ml', 'Mètre linéaire'], 'sac' => ['sac', 'Sac'],
    ];

    public function handle(): int
    {
        $fournisseurs = $this->readJson('import_fournisseurs.json');
        $factures = $this->readJson('import_factures.json');

        if (! $this->option('sans-purge')) {
            $this->purge();
        }

        $this->importSuppliers($fournisseurs);
        [$customers, $products] = $this->importCustomersAndProducts($factures);
        $this->importSales($factures, $customers, $products);

        $this->info(sprintf(
            'Terminé : %d fournisseurs, %d clients, %d ventes, %d articles au catalogue.',
            DB::table('suppliers')->count(),
            DB::table('customers')->count(),
            DB::table('sales')->count(),
            DB::table('products')->count(),
        ));

        return self::SUCCESS;
    }

    /** @return array<int, array<string, mixed>> */
    private function readJson(string $name): array
    {
        $path = database_path('data/'.$name);
        if (! is_file($path)) {
            throw new RuntimeException("Fichier introuvable : {$path}");
        }

        return json_decode((string) file_get_contents($path), true, 512, JSON_THROW_ON_ERROR);
    }

    private function purge(): void
    {
        $this->info('Purge des données de test…');
        Schema::disableForeignKeyConstraints();
        foreach (self::PURGE as $table) {
            if (Schema::hasTable($table)) {
                DB::table($table)->truncate();
            }
        }
        Schema::enableForeignKeyConstraints();
    }

    /** @param array<int, array<string, mixed>> $fournisseurs */
    private function importSuppliers(array $fournisseurs): void
    {
        $i = 0;
        foreach ($fournisseurs as $f) {
            $i++;
            DB::table('suppliers')->insert([
                'code' => sprintf('FR-%03d', $i),
                'name' => $f['name'],
                'ice' => $f['ice'] ?: null,
                'notes' => trim(sprintf(
                    'IF : %s — %s (%d factures 1er trim. 2026, %.2f DH TTC)',
                    $f['if'] ?: '?', $f['nature'] ?: 'achats divers', $f['nb'], $f['ttc'],
                )),
                'is_active' => true,
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }
        $this->info("  {$i} fournisseurs importés.");
    }

    /**
     * @param  array<int, array<string, mixed>>  $factures
     * @return array{0: array<string, int>, 1: array<string, int>}
     */
    private function importCustomersAndProducts(array $factures): array
    {
        // Clients distincts, dans l'ordre d'apparition chronologique.
        $customers = [];
        usort($factures, fn ($a, $b) => strcmp($a['date'], $b['date']));
        foreach ($factures as $f) {
            $name = $f['client'];
            if (isset($customers[$name])) {
                continue;
            }
            $customers[$name] = (int) DB::table('customers')->insertGetId([
                'code' => sprintf('CL-%03d', count($customers) + 1),
                'name' => $name,
                'is_company' => true,
                'ice' => $f['client_ice'] ?? null,
                'balance' => 0,
                'is_active' => true,
                'created_at' => now(),
                'updated_at' => now(),
            ]);
        }
        $this->info('  '.count($customers).' clients importés.');

        // Articles : réutilise le catalogue quand le nom correspond, sinon crée.
        $divers = Category::firstOrCreate(['name' => 'DIVERS'], ['is_active' => true])->id;
        $existing = Product::query()->pluck('id', 'name')
            ->mapWithKeys(fn ($id, $name) => [mb_strtoupper(trim((string) $name)) => (int) $id])
            ->all();

        $products = [];
        $created = 0;
        foreach ($factures as $f) {
            foreach ($f['lines'] as $line) {
                $key = mb_strtoupper(trim((string) $line['description']));
                if (isset($products[$key])) {
                    continue;
                }
                if (isset($existing[$key])) {
                    $products[$key] = $existing[$key];

                    continue;
                }
                $unit = $this->unitId((string) $line['unit']);
                $next = (int) Product::query()->max('id') + 1;
                do {
                    $sku = 'ART-'.str_pad((string) $next, 5, '0', STR_PAD_LEFT);
                    $next++;
                } while (Product::query()->where('sku', $sku)->exists());

                $products[$key] = (int) DB::table('products')->insertGetId([
                    'sku' => $sku,
                    'name' => mb_substr(trim((string) $line['description']), 0, 191),
                    'category_id' => $divers,
                    'unit_id' => $unit,
                    'cost_price' => 0,
                    'sale_price' => $line['unit_price'],
                    'tax_rate' => 0,
                    'is_active' => true,
                    'created_at' => now(),
                    'updated_at' => now(),
                ]);
                $created++;
            }
        }
        $this->info("  {$created} articles créés (".(count($products) - $created).' réutilisés).');

        return [$customers, $products];
    }

    private function unitId(string $label): int
    {
        $key = mb_strtolower(trim($label));
        [$code, $name] = self::UNITS[$key] ?? self::UNITS[''];

        return (int) Unit::firstOrCreate(['code' => $code], ['name' => $name])->id;
    }

    /**
     * @param  array<int, array<string, mixed>>  $factures
     * @param  array<string, int>  $customers
     * @param  array<string, int>  $products
     */
    private function importSales(array $factures, array $customers, array $products): void
    {
        $warehouseId = (int) Warehouse::query()->orderBy('id')->value('id');
        $adminId = User::query()->orderBy('id')->value('id');
        $count = 0;

        foreach ($factures as $f) {
            $subtotal = round(array_sum(array_map(fn ($l) => (float) $l['total'], $f['lines'])), 2);
            $saleId = (int) DB::table('sales')->insertGetId([
                'reference' => $f['number'],
                'type' => 'invoice',
                'status' => 'confirmed',
                'customer_id' => $customers[$f['client']],
                'warehouse_id' => $warehouseId,
                'user_id' => $adminId,
                'subtotal' => $subtotal,
                'discount_percent' => 0,
                'total' => $subtotal,
                'paid_amount' => $subtotal,
                'payment_status' => 'paid',
                'confirmed_at' => $f['date'].' 12:00:00',
                'note' => sprintf(
                    'Import historique %s — HT %.2f / TVA 20%% / TTC %.2f DH',
                    $f['file'], $f['total_ht'], $f['total_ttc'],
                ),
                'created_at' => $f['date'].' 12:00:00',
                'updated_at' => now(),
            ]);

            foreach ($f['lines'] as $line) {
                // La colonne quantité est entière : on arrondit et on répartit
                // le total exact de la ligne sur le prix unitaire.
                $qty = max(1, (int) round((float) $line['qty']));
                $total = round((float) $line['total'], 2);
                DB::table('sale_lines')->insert([
                    'sale_id' => $saleId,
                    'product_id' => $products[mb_strtoupper(trim((string) $line['description']))],
                    'quantity' => $qty,
                    'unit_price' => round($total / $qty, 2),
                    'line_total' => $total,
                    'created_at' => $f['date'].' 12:00:00',
                    'updated_at' => now(),
                ]);
            }
            $count++;
        }
        $this->info("  {$count} factures importées (réglées, sans mouvement de stock).");
    }
}
