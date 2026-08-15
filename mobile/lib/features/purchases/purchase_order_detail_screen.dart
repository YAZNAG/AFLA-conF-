import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api_client.dart';
import '../../core/auth_provider.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import 'purchase_order_form_screen.dart';
import 'purchase_orders_screen.dart';
import 'receive_purchase_order_screen.dart';

/// Détail d'un bon de commande : lignes + actions selon le statut.
/// Actions : envoyer, approuver, annuler, PDF (la réception détaillée se fait
/// sur le web, où la saisie des prix unitaires est plus confortable).
class PurchaseOrderDetailScreen extends StatefulWidget {
  const PurchaseOrderDetailScreen({super.key, required this.orderId});

  final int orderId;

  @override
  State<PurchaseOrderDetailScreen> createState() =>
      _PurchaseOrderDetailScreenState();
}

class _PurchaseOrderDetailScreenState extends State<PurchaseOrderDetailScreen> {
  final _api = ApiClient.instance;

  Map<String, dynamic>? _order;
  bool _loading = true;
  String? _error;
  bool _acting = false;
  bool _changed = false;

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
      final res = await _api.dio
          .get<Map<String, dynamic>>('/purchase-orders/${widget.orderId}');
      if (!mounted) return;
      setState(() {
        // Détail renvoyé sans wrapper `data` (convention du module achats).
        _order = res.data!.containsKey('data')
            ? res.data!['data'] as Map<String, dynamic>
            : res.data;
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

  Future<void> _action(String verb, String path, {Color? color}) async {
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await confirmAction(
      context,
      icon: Icons.help_outline,
      title: verb,
      message: '$verb le bon ${_order?['number']} ?',
      confirmLabel: verb,
      confirmColor: color ?? AppTheme.brand,
    );
    if (!confirmed || !mounted) return;

    setState(() => _acting = true);
    try {
      await _api.dio.post<void>('/purchase-orders/${widget.orderId}/$path');
      if (!mounted) return;
      _changed = true;
      messenger.showSnackBar(SnackBar(
        content: Text('$verb : fait.'),
        backgroundColor: AppTheme.success,
      ));
      await _load();
    } catch (e) {
      showErrorSnack(messenger, friendlyError(e));
    } finally {
      if (mounted) setState(() => _acting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final order = _order;
    final status =
        (order?['status'] as Map<String, dynamic>?) ?? const {};
    final (statusLabel, statusColor) = purchaseStatusBadge(
      status['code'] as String?,
      status['name'] as String?,
    );

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.of(context).pop(_changed);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(order?['number'] as String? ?? 'Bon de commande'),
          actions: [
            if (order != null)
              IconButton(
                tooltip: 'PDF',
                onPressed: () => downloadPurchaseOrderPdf(
                  context,
                  widget.orderId,
                  order['number'] as String? ?? 'bon-commande',
                ),
                icon: const Icon(Icons.picture_as_pdf_outlined),
              ),
          ],
        ),
        body: _loading
            ? const LoadingView()
            : _error != null
                ? ErrorView(message: _error!, onRetry: _load)
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              (order!['supplier'] as Map?)?['name']
                                      as String? ??
                                  '—',
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          StatusBadge(label: statusLabel, color: statusColor),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Lieu : ${(order['warehouse'] as Map?)?['name'] ?? '—'}'
                        '${order['expected_at'] != null ? '\nAttendu le ${order['expected_at']}' : ''}',
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                      if ((order['notes'] as String?)?.isNotEmpty == true) ...[
                        const SizedBox(height: 8),
                        Text('Notes : ${order['notes']}'),
                      ],
                      const Divider(height: 32),
                      const Text(
                        'LIGNES',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                          color: AppTheme.textMuted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      for (final line in (order['lines'] as List<dynamic>? ??
                              const [])
                          .cast<Map<String, dynamic>>())
                        _LineTile(line: line),
                      const SizedBox(height: 24),
                      if (_acting)
                        const Center(child: CircularProgressIndicator())
                      else ...[
                        if (order['can_send'] == true &&
                            auth.can('purchase.create'))
                          _ActionButton(
                            icon: Icons.send_rounded,
                            label: 'Envoyer au fournisseur',
                            color: AppTheme.sky,
                            onPressed: () =>
                                _action('Envoyer', 'send', color: AppTheme.sky),
                          ),
                        if (order['can_approve'] == true &&
                            auth.can('purchase.approve'))
                          _ActionButton(
                            icon: Icons.verified_rounded,
                            label: 'Approuver',
                            color: AppTheme.success,
                            onPressed: () => _action('Approuver', 'approve',
                                color: AppTheme.success),
                          ),
                        if (order['can_cancel'] == true &&
                            auth.can('purchase.create'))
                          _ActionButton(
                            icon: Icons.cancel_outlined,
                            label: 'Annuler le bon',
                            color: AppTheme.danger,
                            onPressed: () => _action('Annuler', 'cancel',
                                color: AppTheme.danger),
                          ),
                        if (order['can_receive'] == true &&
                            auth.can('receipt.create'))
                          _ActionButton(
                            icon: Icons.move_to_inbox_rounded,
                            label: 'Réceptionner la marchandise',
                            color: AppTheme.brand,
                            onPressed: () async {
                              final received =
                                  await Navigator.of(context).push<bool>(
                                MaterialPageRoute(
                                  builder: (_) => ReceivePurchaseOrderScreen(
                                      order: order),
                                ),
                              );
                              if (received == true) {
                                _changed = true;
                                _load();
                              }
                            },
                          ),
                        if ((order['status'] as Map?)?['code'] == 'draft' &&
                            auth.can('purchase.create'))
                          _ActionButton(
                            icon: Icons.edit_rounded,
                            label: 'Modifier le bon',
                            color: AppTheme.navy,
                            onPressed: () async {
                              final edited =
                                  await Navigator.of(context).push<bool>(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      PurchaseOrderFormScreen(order: order),
                                ),
                              );
                              if (edited == true) {
                                _changed = true;
                                _load();
                              }
                            },
                          ),
                      ],
                    ],
                  ),
      ),
    );
  }
}

class _LineTile extends StatelessWidget {
  const _LineTile({required this.line});

  final Map<String, dynamic> line;

  @override
  Widget build(BuildContext context) {
    final product = line['product'] as Map<String, dynamic>? ?? const {};
    final quantity = (line['quantity'] as num?)?.toInt() ?? 0;
    final received = (line['received_quantity'] as num?)?.toInt() ?? 0;
    final complete = received >= quantity && quantity > 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 6),
      child: ListTile(
        dense: true,
        title: Text(product['name'] as String? ?? '—'),
        subtitle: Text(product['sku'] as String? ?? ''),
        trailing: Text(
          '$received / $quantity',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: complete ? AppTheme.success : AppTheme.navy,
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: OutlinedButton.icon(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color),
          minimumSize: const Size(double.infinity, 48),
        ),
        icon: Icon(icon, size: 20),
        label: Text(label),
      ),
    );
  }
}
