import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api_client.dart';
import '../../core/auth_provider.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import 'supplier_form_screen.dart';

/// Liste des fournisseurs : GET /suppliers (recherche serveur).
class SuppliersScreen extends StatefulWidget {
  const SuppliersScreen({super.key});

  @override
  State<SuppliersScreen> createState() => _SuppliersScreenState();
}

class _SuppliersScreenState extends State<SuppliersScreen> {
  final _api = ApiClient.instance;
  final _searchController = TextEditingController();
  Timer? _debounce;

  List<Map<String, dynamic>> _suppliers = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), _load);
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await _api.dio.get<Map<String, dynamic>>(
        '/suppliers',
        queryParameters: {
          if (_searchController.text.trim().isNotEmpty)
            'search': _searchController.text.trim(),
          'per_page': 100,
        },
      );
      final data = res.data!['data'] as List<dynamic>? ?? [];
      if (!mounted) return;
      setState(() {
        _suppliers = data.cast<Map<String, dynamic>>();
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

  Future<void> _openForm({Map<String, dynamic>? supplier}) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => SupplierFormScreen(supplier: supplier),
      ),
    );
    if (changed == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (!auth.can('supplier.view')) return const NotAllowedView();

    return Scaffold(
      appBar: AppBar(title: const Text('Fournisseurs')),
      floatingActionButton: auth.can('supplier.create')
          ? FloatingActionButton.extended(
              onPressed: () => _openForm(),
              icon: const Icon(Icons.add),
              label: const Text('Nouveau'),
            )
          : null,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Rechercher (nom, code, ville)…',
              ),
            ),
          ),
          Expanded(child: _buildBody(auth)),
        ],
      ),
    );
  }

  Widget _buildBody(AuthProvider auth) {
    if (_loading) return const LoadingView();
    if (_error != null) {
      return ErrorView(message: _error!, onRetry: _load);
    }
    if (_suppliers.isEmpty) {
      return const EmptyView(
        icon: Icons.local_shipping_outlined,
        message: 'Aucun fournisseur.',
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(top: 4, bottom: 88),
        itemCount: _suppliers.length,
        itemBuilder: (context, index) {
          final s = _suppliers[index];
          final active = s['is_active'] != false;
          return Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              onTap: auth.can('supplier.update')
                  ? () => _openForm(supplier: s)
                  : null,
              leading: CircleAvatar(
                backgroundColor:
                    active ? AppTheme.brandSoft : AppTheme.skeleton,
                child: Icon(
                  Icons.local_shipping_rounded,
                  color: active ? AppTheme.brand : AppTheme.textFaint,
                ),
              ),
              title: Text(
                s['name'] as String? ?? '',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                [
                  s['code'],
                  s['city'],
                  s['phone'],
                ].whereType<String>().where((v) => v.isNotEmpty).join(' · '),
              ),
              trailing: active
                  ? const Icon(Icons.chevron_right)
                  : const StatusBadge(label: 'Inactif', color: AppTheme.danger),
            ),
          );
        },
      ),
    );
  }
}
