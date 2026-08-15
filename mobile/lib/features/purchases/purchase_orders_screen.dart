import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../../core/api_client.dart';
import '../../core/auth_provider.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import 'purchase_order_detail_screen.dart';
import 'purchase_order_form_screen.dart';

/// Libellé + couleur d'un statut de bon de commande.
(String, Color) purchaseStatusBadge(String? code, String? name) =>
    switch (code) {
      'draft' => ('Brouillon', AppTheme.textFaint),
      'pending_approval' => ('À approuver', AppTheme.warning),
      'sent' => ('Envoyé', AppTheme.sky),
      'partially_received' => ('Reçu partiel', AppTheme.warning),
      'received' => ('Reçu', AppTheme.success),
      'cancelled' => ('Annulé', AppTheme.danger),
      _ => (name ?? '—', AppTheme.textFaint),
    };

/// Télécharge et ouvre le PDF d'un bon de commande.
Future<void> downloadPurchaseOrderPdf(
  BuildContext context,
  int orderId,
  String number,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    final res = await ApiClient.instance.dio.get<List<int>>(
      '/purchase-orders/$orderId/pdf',
      options: Options(responseType: ResponseType.bytes),
    );
    final dir = await getApplicationDocumentsDirectory();
    final safeName = number.replaceAll(RegExp(r'[^\w\-]'), '_');
    final file = File('${dir.path}${Platform.pathSeparator}$safeName.pdf');
    await file.writeAsBytes(res.data ?? const []);
    await OpenFilex.open(file.path);
  } catch (e) {
    showErrorSnack(
      messenger,
      'Téléchargement impossible : ${friendlyError(e)}',
    );
  }
}

/// Liste des bons de commande : GET /purchase-orders.
class PurchaseOrdersScreen extends StatefulWidget {
  const PurchaseOrdersScreen({super.key});

  @override
  State<PurchaseOrdersScreen> createState() => _PurchaseOrdersScreenState();
}

class _PurchaseOrdersScreenState extends State<PurchaseOrdersScreen> {
  final _api = ApiClient.instance;
  final _scrollController = ScrollController();

  final List<Map<String, dynamic>> _orders = [];
  int _page = 0;
  int _lastPage = 1;
  bool _loading = false;
  bool _firstLoadDone = false;
  String? _error;
  String? _statusFilter;
  int? _downloadingId;

  static const _statuses = <(String?, String)>[
    (null, 'Tous'),
    ('draft', 'Brouillons'),
    ('sent', 'Envoyés'),
    ('partially_received', 'Reçus partiels'),
    ('received', 'Reçus'),
    ('cancelled', 'Annulés'),
  ];

  bool get _hasMore => _page < _lastPage;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _load(reset: true);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (position.pixels > position.maxScrollExtent - 300 &&
        _hasMore &&
        !_loading) {
      _load();
    }
  }

  Future<void> _load({bool reset = false}) async {
    if (_loading) return;
    setState(() {
      _loading = true;
      if (reset) {
        _error = null;
        _page = 0;
        _lastPage = 1;
        _orders.clear();
        _firstLoadDone = false;
      }
    });

    try {
      final res = await _api.dio.get<Map<String, dynamic>>(
        '/purchase-orders',
        queryParameters: {
          'per_page': 30,
          'page': _page + 1,
          if (_statusFilter != null) 'status': _statusFilter,
        },
      );
      final body = res.data!;
      final data = body['data'] as List<dynamic>? ?? [];
      final meta = body['meta'] as Map<String, dynamic>? ?? {};
      if (!mounted) return;
      setState(() {
        _page = (meta['current_page'] as num?)?.toInt() ?? _page + 1;
        _lastPage = (meta['last_page'] as num?)?.toInt() ?? _page;
        _orders.addAll(data.cast<Map<String, dynamic>>());
        _firstLoadDone = true;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = friendlyError(e);
        _loading = false;
        _firstLoadDone = true;
      });
    }
  }

  Future<void> _open(Map<String, dynamic> order) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PurchaseOrderDetailScreen(orderId: order['id'] as int),
      ),
    );
    if (changed == true) _load(reset: true);
  }

  Future<void> _download(Map<String, dynamic> order) async {
    setState(() => _downloadingId = order['id'] as int);
    await downloadPurchaseOrderPdf(
      context,
      order['id'] as int,
      order['number'] as String? ?? 'bon-commande',
    );
    if (mounted) setState(() => _downloadingId = null);
  }

  @override
  Widget build(BuildContext context) {
    if (!context.watch<AuthProvider>().can('purchase.view')) {
      return const NotAllowedView();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Bons de commande')),
      floatingActionButton: context.watch<AuthProvider>().can('purchase.create')
          ? FloatingActionButton.extended(
              onPressed: () async {
                final created = await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => const PurchaseOrderFormScreen(),
                  ),
                );
                if (created == true) _load(reset: true);
              },
              icon: const Icon(Icons.add),
              label: const Text('Nouveau bon'),
            )
          : null,
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              children: [
                for (final (code, label) in _statuses)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(label),
                      selected: _statusFilter == code,
                      onSelected: (_) {
                        setState(() => _statusFilter = code);
                        _load(reset: true);
                      },
                    ),
                  ),
              ],
            ),
          ),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (!_firstLoadDone) return const LoadingView();
    if (_error != null && _orders.isEmpty) {
      return ErrorView(message: _error!, onRetry: () => _load(reset: true));
    }
    if (_orders.isEmpty) {
      return const EmptyView(
        icon: Icons.assignment_outlined,
        message: 'Aucun bon de commande.',
      );
    }

    return RefreshIndicator(
      onRefresh: () => _load(reset: true),
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 32),
        itemCount: _orders.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= _orders.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final order = _orders[index];
          final status = order['status'] as Map<String, dynamic>? ?? {};
          final (label, color) = purchaseStatusBadge(
            status['code'] as String?,
            status['name'] as String?,
          );
          final supplier =
              (order['supplier'] as Map?)?['name'] as String? ?? '—';
          final warehouse =
              (order['warehouse'] as Map?)?['name'] as String? ?? '—';

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _open(order),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            order['number'] as String? ?? '',
                            style: const TextStyle(
                              fontFamily: 'monospace',
                              fontWeight: FontWeight.bold,
                              color: AppTheme.navy,
                            ),
                          ),
                        ),
                        StatusBadge(label: label, color: color),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('$supplier · $warehouse',
                        maxLines: 1, overflow: TextOverflow.ellipsis),
                    Text(
                      '${order['lines_count'] ?? 0} référence(s) — '
                      '${order['total_quantity'] ?? 0} commandé(s), '
                      '${order['total_received'] ?? 0} reçu(s)',
                      style: TextStyle(
                          fontSize: 12, color: Colors.grey.shade600),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => _open(order),
                          style: OutlinedButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                          ),
                          icon: const Icon(Icons.open_in_new, size: 18),
                          label: const Text('Ouvrir'),
                        ),
                        const SizedBox(width: 8),
                        OutlinedButton.icon(
                          onPressed: _downloadingId == order['id']
                              ? null
                              : () => _download(order),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.sky,
                            side: const BorderSide(color: AppTheme.sky),
                            visualDensity: VisualDensity.compact,
                          ),
                          icon: _downloadingId == order['id']
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2),
                                )
                              : const Icon(Icons.picture_as_pdf_outlined,
                                  size: 18),
                          label: const Text('PDF'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
