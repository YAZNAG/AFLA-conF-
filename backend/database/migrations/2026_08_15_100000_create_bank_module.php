<?php

declare(strict_types=1);

use App\Domain\Access\Models\Permission;
use App\Domain\Access\Models\Role;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Schema;

/**
 * Comptes bancaires et leurs mouvements.
 *
 * La caisse suit les espèces par lieu ; le compte bancaire suit ce qui sort
 * du circuit espèces (dépôts, chèques remis, virements, frais). Chaque
 * mouvement peut référencer un lieu pour garder la lecture « par lieu »
 * exigée par la gestion quotidienne.
 */
return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasTable('bank_accounts')) {
            Schema::create('bank_accounts', function (Blueprint $table): void {
                $table->id();
                $table->string('name', 100);              // libellé interne (ex. « CIH principal »)
                $table->string('bank', 100)->nullable();  // établissement
                $table->string('account_number', 50)->nullable();
                $table->decimal('opening_balance', 14, 2)->default(0);
                $table->boolean('is_active')->default(true);
                $table->timestamps();
            });
        }

        if (! Schema::hasTable('bank_transactions')) {
            Schema::create('bank_transactions', function (Blueprint $table): void {
                $table->id();
                $table->foreignId('bank_account_id')->constrained('bank_accounts')->cascadeOnDelete();
                // Lieu concerné (dépôt de la recette d'un lieu, etc.) — nullable :
                // certains mouvements (frais bancaires) n'ont pas de lieu.
                $table->foreignId('warehouse_id')->nullable()->constrained('warehouses')->nullOnDelete();

                // 'in' crédite le compte, 'out' le débite.
                $table->string('direction', 3);

                // deposit / withdrawal / cheque_in / cheque_out / transfer / fee / other
                $table->string('type', 15)->default('other');

                $table->decimal('amount', 14, 2);
                $table->string('label');                    // libellé lisible
                $table->string('reference', 100)->nullable(); // n° de remise, de virement…
                $table->date('transaction_date');
                $table->foreignId('cheque_id')->nullable()->constrained('cheques')->nullOnDelete();
                $table->foreignId('created_by')->nullable()->constrained('users')->nullOnDelete();
                $table->timestamps();

                $table->index(['bank_account_id', 'transaction_date']);
                $table->index('warehouse_id');
            });
        }

        // Permissions du module — attachées au rôle admin pour les bases déjà
        // en production (le seeder complet le fait pour les bases neuves).
        $admin = Role::where('name', 'admin')->first();
        foreach ([
            ['name' => 'bank.view', 'display_name' => 'Voir les comptes bancaires'],
            ['name' => 'bank.manage', 'display_name' => 'Gérer les comptes bancaires'],
        ] as $perm) {
            $permission = Permission::firstOrCreate(
                ['name' => $perm['name']],
                ['display_name' => $perm['display_name'], 'module' => 'bank'],
            );
            $admin?->permissions()->syncWithoutDetaching([$permission->id]);
        }

        Cache::flush();
    }

    public function down(): void
    {
        Schema::dropIfExists('bank_transactions');
        Schema::dropIfExists('bank_accounts');
        Permission::whereIn('name', ['bank.view', 'bank.manage'])->delete();
        Cache::flush();
    }
};
