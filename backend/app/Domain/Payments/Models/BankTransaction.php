<?php

declare(strict_types=1);

namespace App\Domain\Payments\Models;

use App\Domain\Warehouses\Models\Warehouse;
use App\Models\User;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

final class BankTransaction extends Model
{
    /** Types de mouvement acceptés par l'API. */
    public const TYPES = ['deposit', 'withdrawal', 'cheque_in', 'cheque_out', 'transfer', 'fee', 'other'];

    protected $fillable = [
        'bank_account_id',
        'warehouse_id',
        'direction',
        'type',
        'amount',
        'label',
        'reference',
        'transaction_date',
        'cheque_id',
        'created_by',
    ];

    protected function casts(): array
    {
        return [
            'amount' => 'decimal:2',
            'transaction_date' => 'date:Y-m-d',
        ];
    }

    /** @return BelongsTo<BankAccount, $this> */
    public function account(): BelongsTo
    {
        return $this->belongsTo(BankAccount::class, 'bank_account_id');
    }

    /** @return BelongsTo<Warehouse, $this> */
    public function warehouse(): BelongsTo
    {
        return $this->belongsTo(Warehouse::class);
    }

    /** @return BelongsTo<User, $this> */
    public function creator(): BelongsTo
    {
        return $this->belongsTo(User::class, 'created_by');
    }
}
