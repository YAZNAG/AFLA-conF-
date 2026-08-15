<?php

declare(strict_types=1);

namespace App\Http\Controllers\Api\V1;

use App\Domain\Payments\Models\BankAccount;
use App\Domain\Payments\Models\BankTransaction;
use App\Http\Controllers\Controller;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

final class BankAccountController extends Controller
{
    /** Comptes actifs avec leur solde courant. */
    public function index(): JsonResponse
    {
        $accounts = BankAccount::query()
            ->orderBy('name')
            ->get()
            ->map(fn (BankAccount $account) => [
                'id' => $account->id,
                'name' => $account->name,
                'bank' => $account->bank,
                'account_number' => $account->account_number,
                'opening_balance' => (float) $account->opening_balance,
                'is_active' => $account->is_active,
                'balance' => $account->balance(),
            ]);

        return response()->json(['data' => $accounts]);
    }

    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:100'],
            'bank' => ['nullable', 'string', 'max:100'],
            'account_number' => ['nullable', 'string', 'max:50'],
            'opening_balance' => ['nullable', 'numeric'],
        ]);

        $account = BankAccount::create($validated + ['is_active' => true]);

        return response()->json(['data' => $account], 201);
    }

    public function update(Request $request, BankAccount $bankAccount): JsonResponse
    {
        $validated = $request->validate([
            'name' => ['sometimes', 'string', 'max:100'],
            'bank' => ['nullable', 'string', 'max:100'],
            'account_number' => ['nullable', 'string', 'max:50'],
            'opening_balance' => ['sometimes', 'numeric'],
            'is_active' => ['sometimes', 'boolean'],
        ]);

        $bankAccount->update($validated);

        return response()->json(['data' => $bankAccount->fresh()]);
    }

    /** Mouvements d'un compte, filtrables par lieu / période / type. */
    public function transactions(Request $request, BankAccount $bankAccount): JsonResponse
    {
        $transactions = $bankAccount->transactions()
            ->with(['warehouse:id,name', 'creator:id,name'])
            ->when($request->integer('warehouse_id') > 0, fn ($q) => $q->where('warehouse_id', $request->integer('warehouse_id')))
            ->when($request->string('type')->isNotEmpty(), fn ($q) => $q->where('type', $request->string('type')->value()))
            ->when($request->string('date_from')->isNotEmpty(), fn ($q) => $q->whereDate('transaction_date', '>=', $request->string('date_from')->value()))
            ->when($request->string('date_to')->isNotEmpty(), fn ($q) => $q->whereDate('transaction_date', '<=', $request->string('date_to')->value()))
            ->orderByDesc('transaction_date')
            ->orderByDesc('id')
            ->paginate(min($request->integer('per_page', 30), 100));

        return response()->json($transactions);
    }

    public function storeTransaction(Request $request, BankAccount $bankAccount): JsonResponse
    {
        $validated = $request->validate([
            'direction' => ['required', Rule::in(['in', 'out'])],
            'type' => ['required', Rule::in(BankTransaction::TYPES)],
            'amount' => ['required', 'numeric', 'gt:0'],
            'label' => ['required', 'string', 'max:255'],
            'reference' => ['nullable', 'string', 'max:100'],
            'transaction_date' => ['required', 'date'],
            'warehouse_id' => ['nullable', 'integer', 'exists:warehouses,id'],
        ]);

        $transaction = $bankAccount->transactions()->create(
            $validated + ['created_by' => $request->user()?->id],
        );

        return response()->json([
            'data' => $transaction->load(['warehouse:id,name']),
            'balance' => $bankAccount->balance(),
        ], 201);
    }
}
