import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api_client.dart';
import '../../core/auth_provider.dart';
import '../../core/format.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

/// Crédits fournisseurs : bons de réception non soldés.
/// GET /supplier-credits, règlement via POST /goods-receipts/{id}/pay.
class SupplierCreditsScreen extends StatefulWidget {
  const SupplierCreditsScreen({super.key});

  @override
  State<SupplierCreditsScreen> createState() => _SupplierCreditsScreenState();
}

class _SupplierCreditsScreenState extends State<SupplierCreditsScreen> {
  final _api = ApiClient.instance;

  List<Map<String, dynamic>> _rows = [];
  double _totalDue = 0;
  bool _loading = true;
  String? _error;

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
      final res =
          await _api.dio.get<Map<String, dynamic>>('/supplier-credits');
      final data = res.data!['data'] as Map<String, dynamic>;
      if (!mounted) return;
      setState(() {
        _rows = (data['rows'] as List<dynamic>? ?? [])
            .cast<Map<String, dynamic>>();
        _totalDue = (data['total_due'] as num?)?.toDouble() ?? 0;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = friendlyError(e);
        _loading = false;
      });
    }
  }

  Future<void> _pay(Map<String, dynamic> row) async {
    final remaining = (row['remaining_amount'] as num?)?.toDouble() ?? 0;
    final controller =
        TextEditingController(text: remaining.toStringAsFixed(2));
    final notesController = TextEditingController();
    final messenger = ScaffoldMessenger.of(context);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Régler ${row['number']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Fournisseur : ${(row['supplier'] as Map?)?['name'] ?? '—'}\n'
              'Reste dû : ${formatMoney(remaining)}',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Montant réglé (DH)',
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: notesController,
              decoration: const InputDecoration(
                labelText: 'Note (facultatif)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Régler'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final amount =
        double.tryParse(controller.text.trim().replaceAll(',', '.'));
    if (amount == null || amount <= 0) {
      showErrorSnack(messenger, 'Montant invalide.');
      return;
    }

    try {
      await _api.dio.post<void>(
        '/goods-receipts/${row['id']}/pay',
        data: {
          'amount': amount,
          if (notesController.text.trim().isNotEmpty)
            'notes': notesController.text.trim(),
        },
      );
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(
        content: Text('Règlement de ${formatMoney(amount)} enregistré.'),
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
    if (!auth.can('receipt.view')) return const NotAllowedView();
    final canPay = auth.can('receipt.pay');

    return Scaffold(
      appBar: AppBar(title: const Text('Crédits fournisseurs')),
      body: _loading
          ? const LoadingView()
          : _error != null
              ? ErrorView(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 32),
                    children: [
                      Card(
                        margin: const EdgeInsets.all(16),
                        color: AppTheme.brandSoft,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              const Icon(Icons.account_balance_wallet_rounded,
                                  color: AppTheme.brand, size: 32),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const Text('Total dû aux fournisseurs'),
                                    Text(
                                      formatMoney(_totalDue),
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.brandDeep,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (_rows.isEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 48),
                          child: EmptyView(
                            icon: Icons.check_circle_outline,
                            message: 'Aucun crédit fournisseur en cours.',
                          ),
                        ),
                      for (final row in _rows)
                        _CreditTile(
                          row: row,
                          onPay: canPay ? () => _pay(row) : null,
                        ),
                    ],
                  ),
                ),
    );
  }
}

class _CreditTile extends StatelessWidget {
  const _CreditTile({required this.row, this.onPay});

  final Map<String, dynamic> row;
  final VoidCallback? onPay;

  @override
  Widget build(BuildContext context) {
    final supplier = (row['supplier'] as Map?)?['name'] as String? ?? '—';
    final status = row['payment_status'] as String? ?? 'unpaid';
    final remaining = (row['remaining_amount'] as num?)?.toDouble() ?? 0;
    final total = (row['total_amount'] as num?)?.toDouble() ?? 0;

    final (label, color) = switch (status) {
      'partial' => ('Partiel', AppTheme.warning),
      _ => ('Non payé', AppTheme.danger),
    };

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        row['number'] as String? ?? '',
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontWeight: FontWeight.bold,
                          color: AppTheme.navy,
                        ),
                      ),
                      Text(supplier,
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                      if (row['received_at'] != null)
                        Text(
                          'Reçu le ${row['received_at']}',
                          style: TextStyle(
                              fontSize: 11, color: Colors.grey.shade600),
                        ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      formatMoney(remaining),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppTheme.danger,
                      ),
                    ),
                    Text(
                      'sur ${formatMoney(total)}',
                      style: TextStyle(
                          fontSize: 11, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                StatusBadge(label: label, color: color),
                const Spacer(),
                if (onPay != null)
                  OutlinedButton.icon(
                    onPressed: onPay,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.success,
                      side: const BorderSide(color: AppTheme.success),
                      visualDensity: VisualDensity.compact,
                    ),
                    icon: const Icon(Icons.payments_rounded, size: 18),
                    label: const Text('Régler'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
