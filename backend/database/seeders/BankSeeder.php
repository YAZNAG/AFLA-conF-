<?php

declare(strict_types=1);

namespace Database\Seeders;

use App\Domain\Payments\Models\BankAccount;
use Illuminate\Database\Seeder;

final class BankSeeder extends Seeder
{
    /** Compte par défaut : celui porté sur le papier à en-tête. */
    public function run(): void
    {
        BankAccount::updateOrCreate(
            ['name' => 'CIH principal'],
            [
                'bank' => 'CIH — Agence Agadir Founty',
                'account_number' => '230 010 6349043221031900 48',
                'opening_balance' => 0,
                'is_active' => true,
            ],
        );
    }
}
