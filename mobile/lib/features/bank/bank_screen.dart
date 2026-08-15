import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api_client.dart';
import '../../core/auth_provider.dart';
import '../../core/format.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../models/warehouse.dart';

/// Compte bancaire : solde + mouvements (GET /bank-accounts,
/// GET|POST /bank-accounts/{id}/transactions).
///
/// Les mouvements sont filtrables par lieu pour garder la lecture
/// « quotidien / mensuel par lieu » de la caisse.
class BankScreen extends StatefulWidget {
  const BankScreen({super.key});

  @override
  State<BankScreen> createState() => _BankScreenState();
}

class _BankScreenState extends State<BankScreen> {
  final _api = ApiClient.instance;

  List<Map<String, dynamic>> _accounts = [];
  Map<String, dynamic>? _account;
  List<Map<String, dynamic>> _transactions = [];
  List<Warehouse> _warehouses = [];
  int? _warehouseFilter;

  bool _loading = true;
  bool _loadingTx = false;
  String? _error;

  static const _typeLabels = <String, String>{
    'deposit': 'Dépôt espèces',
    'withdrawal': 'Retrait',
    'cheque_in': 'Remise de chèque',
    'cheque_out': 'Chèque émis',
    'transfer': 'Virement',
    'fee': 'Frais bancaires',
    'other': 'Autre',
  };

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await _api.dio.get<Map<String, dynamic>>('/bank-accounts');
      final accounts = (res.data!['data'] as List<dynamic>? ?? [])
          .cast<Map<String, dynamic>>();

      // Lieux pour le filtre — silencieux si refusé.
      List<Warehouse> warehouses = [];
      try {
        final wres = await _api.dio.get<Map<String, dynamic>>('/warehouses');
        warehouses = (wres.data!['data'] as List<dynamic>? ?? [])
            .map((e) => Warehouse.fromJson(e as Map<String, dynamic>))
            .toList();
      } catch (_) {}

      if (!mounted) return;
      setState(() {
        _accounts = accounts;
        _account = accounts.isEmpty
            ? null
            : accounts.firstWhere(
                (a) => a['id'] == _account?['id'],
                orElse: () => accounts.first,
              );
        _warehouses = warehouses;
        _loading = false;
      });
      if (_account != null) await _loadTransactions();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = friendlyError(e);
        _loading = false;
      });
    }
  }

  Future<void> _loadTransactions() async {
    final account = _account;
    if (account == null) return;
    setState(() => _loadingTx = true);
    try {
      final res = await _api.dio.get<Map<String, dynamic>>(
        '/bank-accounts/${account['id']}/transactions',
        queryParameters: {
          'per_page': 60,
          if (_warehouseFilter != null) 'warehouse_id': _warehouseFilter,
        },
      );
      if (!mounted) return;
      setState(() {
        _transactions = (res.data!['data'] as List<dynamic>? ?? [])
            .cast<Map<String, dynamic>>();
        _loadingTx = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loadingTx = false);
    }
  }

  Future<void> _addTransaction() async {
    final account = _account;
    if (account == null) return;
    final messenger = ScaffoldMessenger.of(context);

    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => _TransactionSheet(
        warehouses: _warehouses,
        typeLabels: _typeLabels,
      ),
    );
    if (result == null || !mounted) return;

    try {
      await _api.dio.post<void>(
        '/bank-accounts/${account['id']}/transactions',
        data: result,
      );
      if (!mounted) return;
      messenger.showSnackBar(const SnackBar(
        content: Text('Mouvement enregistré.'),
        backgroundColor: AppTheme.success,
      ));
      _load();
    } catch (e) {
      showErrorSnack(messenger, friendlyError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (!auth.can('bank.view')) return const NotAllowedView();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Compte bancaire'),
        actions: [
          if (_accounts.length > 1)
            PopupMenuButton<int>(
              icon: const Icon(Icons.account_balance_rounded),
              onSelected: (id) {
                setState(() => _account =
                    _accounts.firstWhere((a) => a['id'] == id));
                _loadTransactions();
              },
              itemBuilder: (_) => [
                for (final a in _accounts)
                  PopupMenuItem(
                    value: a['id'] as int,
                    child: Text(a['name'] as String? ?? ''),
                  ),
              ],
            ),
        ],
      ),
      floatingActionButton: auth.can('bank.manage') && _account != null
          ? FloatingActionButton.extended(
              onPressed: _addTransaction,
              icon: const Icon(Icons.add),
              label: const Text('Mouvement'),
            )
          : null,
      body: _loading
          ? const LoadingView()
          : _error != null
              ? ErrorView(message: _error!, onRetry: _load)
              : _account == null
                  ? const EmptyView(
                      icon: Icons.account_balance_outlined,
                      message: 'Aucun compte bancaire configuré.',
                    )
                  : RefreshIndicator(
                      onRefresh: _load,
                      child: _buildAccount(),
                    ),
    );
  }

  Widget _buildAccount() {
    final account = _account!;
    final balance = (account['balance'] as num?)?.toDouble() ?? 0;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 88),
      children: [
        Card(
          margin: const EdgeInsets.all(16),
          color: AppTheme.navy,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account['name'] as String? ?? '',
                  style: const TextStyle(
                      color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  formatMoney(balance),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (account['bank'] != null ||
                    account['account_number'] != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    [account['bank'], account['account_number']]
                        .whereType<String>()
                        .join('\n'),
                    style: const TextStyle(
                        color: Colors.white60, fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (_warehouses.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DropdownButtonFormField<int?>(
              initialValue: _warehouseFilter,
              decoration: const InputDecoration(
                labelText: 'Filtrer par lieu',
                prefixIcon: Icon(Icons.store_mall_directory_outlined),
              ),
              items: [
                const DropdownMenuItem(value: null, child: Text('Tous')),
                for (final w in _warehouses)
                  DropdownMenuItem(value: w.id, child: Text(w.name)),
              ],
              onChanged: (v) {
                setState(() => _warehouseFilter = v);
                _loadTransactions();
              },
            ),
          ),
        const SizedBox(height: 8),
        if (_loadingTx)
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_transactions.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 32),
            child: EmptyView(
              icon: Icons.receipt_long_outlined,
              message: 'Aucun mouvement.',
            ),
          )
        else
          for (final tx in _transactions) _TransactionTile(tx: tx),
      ],
    );
  }
}

class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.tx});

  final Map<String, dynamic> tx;

  @override
  Widget build(BuildContext context) {
    final isIn = tx['direction'] == 'in';
    final amount = (tx['amount'] as num?)?.toDouble() ?? 0;
    final warehouse = (tx['warehouse'] as Map?)?['name'] as String?;
    final date = (tx['transaction_date'] as String? ?? '').split('T').first;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      child: ListTile(
        dense: true,
        leading: CircleAvatar(
          backgroundColor:
              isIn ? AppTheme.successSoft : AppTheme.dangerSoft,
          child: Icon(
            isIn ? Icons.south_west_rounded : Icons.north_east_rounded,
            color: isIn ? AppTheme.success : AppTheme.danger,
            size: 20,
          ),
        ),
        title: Text(tx['label'] as String? ?? ''),
        subtitle: Text(
          [date, ?warehouse].where((v) => v.isNotEmpty).join(' · '),
        ),
        trailing: Text(
          '${isIn ? '+' : '−'} ${formatMoney(amount)}',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: isIn ? AppTheme.success : AppTheme.danger,
          ),
        ),
      ),
    );
  }
}

/// Feuille de saisie d'un mouvement bancaire.
class _TransactionSheet extends StatefulWidget {
  const _TransactionSheet({
    required this.warehouses,
    required this.typeLabels,
  });

  final List<Warehouse> warehouses;
  final Map<String, String> typeLabels;

  @override
  State<_TransactionSheet> createState() => _TransactionSheetState();
}

class _TransactionSheetState extends State<_TransactionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  final _label = TextEditingController();
  final _reference = TextEditingController();

  String _direction = 'in';
  String _type = 'deposit';
  int? _warehouseId;
  DateTime _date = DateTime.now();

  @override
  void dispose() {
    _amount.dispose();
    _label.dispose();
    _reference.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop({
      'direction': _direction,
      'type': _type,
      'amount': double.parse(_amount.text.trim().replaceAll(',', '.')),
      'label': _label.text.trim(),
      if (_reference.text.trim().isNotEmpty)
        'reference': _reference.text.trim(),
      'transaction_date':
          '${_date.year}-${_date.month.toString().padLeft(2, '0')}-${_date.day.toString().padLeft(2, '0')}',
      if (_warehouseId != null) 'warehouse_id': _warehouseId,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Nouveau mouvement',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'in',
                    label: Text('Entrée'),
                    icon: Icon(Icons.south_west_rounded),
                  ),
                  ButtonSegment(
                    value: 'out',
                    label: Text('Sortie'),
                    icon: Icon(Icons.north_east_rounded),
                  ),
                ],
                selected: {_direction},
                onSelectionChanged: (s) =>
                    setState(() => _direction = s.first),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _type,
                decoration: const InputDecoration(labelText: 'Type'),
                items: [
                  for (final entry in widget.typeLabels.entries)
                    DropdownMenuItem(
                        value: entry.key, child: Text(entry.value)),
                ],
                onChanged: (v) => setState(() => _type = v ?? 'other'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _amount,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Montant (DH)'),
                validator: (v) {
                  final parsed =
                      double.tryParse((v ?? '').trim().replaceAll(',', '.'));
                  if (parsed == null || parsed <= 0) {
                    return 'Montant invalide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _label,
                decoration: const InputDecoration(
                    labelText: 'Libellé (ex. Dépôt recette du jour)'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Obligatoire' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _reference,
                decoration: const InputDecoration(
                    labelText: 'Référence (n° remise, facultatif)'),
              ),
              const SizedBox(height: 12),
              if (widget.warehouses.isNotEmpty)
                DropdownButtonFormField<int?>(
                  initialValue: _warehouseId,
                  decoration:
                      const InputDecoration(labelText: 'Lieu concerné'),
                  items: [
                    const DropdownMenuItem(
                        value: null, child: Text('Aucun / global')),
                    for (final w in widget.warehouses)
                      DropdownMenuItem(value: w.id, child: Text(w.name)),
                  ],
                  onChanged: (v) => setState(() => _warehouseId = v),
                ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _date,
                    firstDate: DateTime(2024),
                    lastDate: DateTime.now().add(const Duration(days: 1)),
                  );
                  if (picked != null) setState(() => _date = picked);
                },
                icon: const Icon(Icons.event_rounded),
                label: Text(
                  'Date : ${_date.day.toString().padLeft(2, '0')}/${_date.month.toString().padLeft(2, '0')}/${_date.year}',
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _submit,
                style: FilledButton.styleFrom(minimumSize: const Size(0, 50)),
                child: const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
