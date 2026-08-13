<?php

declare(strict_types=1);

namespace Database\Seeders;

use App\Domain\Warehouses\Models\Warehouse;
use App\Domain\Warehouses\Models\WarehouseType;
use Illuminate\Database\Seeder;

final class WarehouseSeeder extends Seeder
{
    /**
     * @var array<int, array{code: string, name: string, type: string, city: string, parent?: string}>
     */
    public const WAREHOUSES = [
        ['code' => 'DEP-01', 'name' => 'Dépôt AFLA CONFIANCE', 'type' => 'depot', 'city' => 'Inezgane'],
        ['code' => 'VEH-01', 'name' => 'Véhicule AFLA', 'type' => 'vehicle', 'city' => 'Inezgane', 'parent' => 'DEP-01'],
    ];

    public function run(): void
    {
        $types = WarehouseType::pluck('id', 'code');

        foreach (self::WAREHOUSES as $warehouse) {
            $parentId = isset($warehouse['parent'])
                ? Warehouse::where('code', $warehouse['parent'])->value('id')
                : null;

            Warehouse::updateOrCreate(
                ['code' => $warehouse['code']],
                [
                    'name' => $warehouse['name'],
                    'warehouse_type_id' => $types[$warehouse['type']],
                    'parent_id' => $parentId,
                    'city' => $warehouse['city'],
                    'is_active' => true,
                ],
            );
        }
    }
}
