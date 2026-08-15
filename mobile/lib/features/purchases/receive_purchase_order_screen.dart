import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api_client.dart';
import '../../core/auth_provider.dart';
import '../../core/format.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

/// Réception d'un bon de commande : quantités + prix unitaires par ligne.
/// POST /purchase-orders/{id}/receive — crée le bon de réception et le
/// crédit fournisseur associé (réglable ensuite dans Crédits fournisseurs).
class ReceivePurchaseOrderScreen extends StatefulWidget {
  const ReceivePurchaseOrderScreen({super.key, required this.order});

  /// Détail complet du bon (avec `lines`).
  final Map<String, dynamic> order;

  @override
  State<ReceivePurchaseOrderScreen> createState() =>
      _ReceivePurchaseOrderScreenState();
}

class _LineInput {
  _LineInput({
    required this.lineId,
    required this.sku,
    required this.name,
    required this.remaining,
    required this.qty,
    required this.price,
  });

  final int lineId;
  final String sku;
  final String name;
  final int remaining;
  final TextEditingController qty;
  final TextEditingController price;
}

class _ReceivePurchaseOrderScreenState
    extends State<ReceivePurchaseOrderScreen> {
  final _api = ApiClient.instance;
  final _invoice = TextEditingController();
  final List<_LineInput> _inputs = [];
  DateTime _receivedAt = DateTime.now();
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    for (final raw in (widget.order['lines'] as List<dynamic>? ?? const [])) {
      final line = raw as Map<String, dynamic>;
      final remaining = (line['remaining'] as num?)?.toInt() ??
          ((line['quantity'] as num?)?.toInt() ?? 0) -
              ((line['received_quantity'] as num?)?.toInt() ?? 0);
      if (remaining <= 0) continue;
      final product = line['product'] as Map<String, dynamic>? ?? const {};
      _inputs.add(_LineInput(
        lineId: line['id'] as int,
        sku: product['sku'] as String? ?? '',
        name: product['name'] as String? ?? '',
        remaining: remaining,
        qty: TextEditingController(text: '$remaining'),
        price: TextEditingController(
          text: line['last_price_known']?.toString() ?? '',
        ),
      ));
    }
  }

  @override
  void dispose() {
    _invoice.dispose();
    for (final input in _inputs) {
      input.qty.dispose();
      input.price.dispose();
    }
    super.dispose();
  }

  double get _total {
    double sum = 0;
    for (final input in _inputs) {
      final qty = int.tryParse(input.qty.text.trim()) ?? 0;
      final price =
          double.tryParse(input.price.text.trim().replaceAll(',', '.')) ?? 0;
      sum += qty * price;
    }
    return sum;
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);

    final lines = <Map<String, dynamic>>[];
    for (final input in _inputs) {
      final qty = int.tryParse(input.qty.text.trim()) ?? 0;
      if (qty <= 0) continue;
      final price =
          double.tryParse(input.price.text.trim().replaceAll(',', '.'));
      if (price == null || price < 0) {
        showErrorSnack(
            messenger, 'Prix manquant ou invalide pour ${input.sku}.');
        return;
      }
      lines.add({
        'purchase_order_line_id': input.lineId,
        'quantity': qty,
        'unit_price': price,
      });
    }
    if (lines.isEmpty) {
      showErrorSnack(messenger, 'Saisissez au moins une quantité reçue.');
      return;
    }

    setState(() => _saving = true);
    try {
      final res = await _api.dio.post<Map<String, dynamic>>(
        '/purchase-orders/${widget.order['id']}/receive',
        data: {
          'received_at':
              '${_receivedAt.year}-${_receivedAt.month.toString().padLeft(2, '0')}-${_receivedAt.day.toString().padLeft(2, '0')}',
          if (_invoice.text.trim().isNotEmpty)
            'invoice_number': _invoice.text.trim(),
          'lines': lines,
        },
      );
      if (!mounted) return;
      final number = (res.data?['number'] ??
              (res.data?['data'] as Map?)?['number'] ??
              '') as String;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Bon de réception $number créé.'),
        backgroundColor: AppTheme.success,
      ));
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      showErrorSnack(messenger, friendlyError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!context.watch<AuthProvider>().can('receipt.create')) {
      return const NotAllowedView();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Réception ${widget.order['number']}'),
      ),
      body: _inputs.isEmpty
          ? const EmptyView(
              icon: Icons.check_circle_outline,
              message: 'Tout est déjà reçu sur ce bon.',
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _receivedAt,
                      firstDate:
                          DateTime.now().subtract(const Duration(days: 60)),
                      lastDate: DateTime.now(),
                    );
                    if (picked != null) {
                      setState(() => _receivedAt = picked);
                    }
                  },
                  icon: const Icon(Icons.event_rounded),
                  label: Text(
                    'Reçu le ${_receivedAt.day.toString().padLeft(2, '0')}/${_receivedAt.month.toString().padLeft(2, '0')}/${_receivedAt.year}',
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _invoice,
                  decoration: const InputDecoration(
                    labelText: 'N° facture fournisseur (facultatif)',
                    prefixIcon: Icon(Icons.receipt_long_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                for (final input in _inputs)
                  Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(input.name,
                              maxLines: 2, overflow: TextOverflow.ellipsis),
                          Text(
                            '${input.sku} — reste ${input.remaining} à recevoir',
                            style: AppTheme.codeStyle.copyWith(fontSize: 12),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: input.qty,
                                  keyboardType: TextInputType.number,
                                  onChanged: (_) => setState(() {}),
                                  decoration: const InputDecoration(
                                    labelText: 'Qté reçue',
                                    isDense: true,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  controller: input.price,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                          decimal: true),
                                  onChanged: (_) => setState(() {}),
                                  decoration: const InputDecoration(
                                    labelText: 'Prix unitaire (DH)',
                                    isDense: true,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                Card(
                  color: AppTheme.brandSoft,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total de la réception',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                        Text(
                          formatMoney(_total),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.brandDeep,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  style:
                      FilledButton.styleFrom(minimumSize: const Size(0, 52)),
                  icon: _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.move_to_inbox_rounded),
                  label: const Text('Valider la réception'),
                ),
                const SizedBox(height: 32),
              ],
            ),
    );
  }
}
