import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

import '../../core/api_client.dart';
import '../../core/auth_provider.dart';
import '../../core/format.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';

/// Bons de réception : GET /goods-receipts (+ PDF).
class GoodsReceiptsScreen extends StatefulWidget {
  const GoodsReceiptsScreen({super.key});

  @override
  State<GoodsReceiptsScreen> createState() => _GoodsReceiptsScreenState();
}

class _GoodsReceiptsScreenState extends State<GoodsReceiptsScreen> {
  final _api = ApiClient.instance;
  final _scrollController = ScrollController();

  final List<Map<String, dynamic>> _receipts = [];
  int _page = 0;
  int _lastPage = 1;
  bool _loading = false;
  bool _firstLoadDone = false;
  String? _error;
  int? _downloadingId;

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
        _receipts.clear();
        _firstLoadDone = false;
      }
    });

    try {
      final res = await _api.dio.get<Map<String, dynamic>>(
        '/goods-receipts',
        queryParameters: {'per_page': 30, 'page': _page + 1},
      );
      final body = res.data!;
      final data = body['data'] as List<dynamic>? ?? [];
      final meta = body['meta'] as Map<String, dynamic>? ?? {};
      if (!mounted) return;
      setState(() {
        _page = (meta['current_page'] as num?)?.toInt() ?? _page + 1;
        _lastPage = (meta['last_page'] as num?)?.toInt() ?? _page;
        _receipts.addAll(data.cast<Map<String, dynamic>>());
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

  Future<void> _download(Map<String, dynamic> receipt) async {
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _downloadingId = receipt['id'] as int);
    try {
      final res = await _api.dio.get<List<int>>(
        '/goods-receipts/${receipt['id']}/pdf',
        options: Options(responseType: ResponseType.bytes),
      );
      final dir = await getApplicationDocumentsDirectory();
      final safeName = (receipt['number'] as String? ?? 'bon-reception')
          .replaceAll(RegExp(r'[^\w\-]'), '_');
      final file = File('${dir.path}${Platform.pathSeparator}$safeName.pdf');
      await file.writeAsBytes(res.data ?? const []);
      await OpenFilex.open(file.path);
    } catch (e) {
      showErrorSnack(
        messenger,
        'Téléchargement impossible : ${friendlyError(e)}',
      );
    } finally {
      if (mounted) setState(() => _downloadingId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!context.watch<AuthProvider>().can('receipt.view')) {
      return const NotAllowedView();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Bons de réception')),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (!_firstLoadDone) return const LoadingView();
    if (_error != null && _receipts.isEmpty) {
      return ErrorView(message: _error!, onRetry: () => _load(reset: true));
    }
    if (_receipts.isEmpty) {
      return const EmptyView(
        icon: Icons.move_to_inbox_outlined,
        message: 'Aucun bon de réception.',
      );
    }

    return RefreshIndicator(
      onRefresh: () => _load(reset: true),
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: _receipts.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= _receipts.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final receipt = _receipts[index];
          final paymentStatus =
              receipt['payment_status'] as String? ?? 'unpaid';
          final (payLabel, payColor) = switch (paymentStatus) {
            'paid' => ('Payé', AppTheme.success),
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
                        child: Text(
                          receipt['number'] as String? ?? '',
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.bold,
                            color: AppTheme.navy,
                          ),
                        ),
                      ),
                      Text(
                        formatMoney(
                            (receipt['total_amount'] as num?)?.toDouble()),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: AppTheme.navy,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${(receipt['supplier'] as Map?)?['name'] ?? '—'} · '
                    '${(receipt['warehouse'] as Map?)?['name'] ?? '—'}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    [
                      if (receipt['received_at'] != null)
                        'Reçu le ${receipt['received_at']}',
                      if ((receipt['purchase_order'] as Map?)?['number']
                          != null)
                        'BC ${(receipt['purchase_order'] as Map)['number']}',
                      '${receipt['lines_count'] ?? 0} ligne(s)',
                    ].join(' · '),
                    style:
                        TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      StatusBadge(label: payLabel, color: payColor),
                      const Spacer(),
                      OutlinedButton.icon(
                        onPressed: _downloadingId == receipt['id']
                            ? null
                            : () => _download(receipt),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppTheme.sky,
                          side: const BorderSide(color: AppTheme.sky),
                          visualDensity: VisualDensity.compact,
                        ),
                        icon: _downloadingId == receipt['id']
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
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
          );
        },
      ),
    );
  }
}
