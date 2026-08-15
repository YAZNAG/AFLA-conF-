import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api_client.dart';
import '../../core/auth_provider.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../models/product.dart';
import '../../models/supplier.dart';
import '../../models/warehouse.dart';
import '../shared/product_picker.dart';
import '../shared/supplier_picker.dart';

/// Ligne en cours de saisie sur le bon.
class _LineDraft {
  _LineDraft({
    required this.productId,
    required this.sku,
    required this.name,
    this.quantity = 1,
    this.lineId,
  });

  final int productId;
  final String sku;
  final String name;
  int quantity;

  /// Renseigné en modification : id de la ligne côté serveur.
  final int? lineId;
}

/// Création (POST /purchase-orders) ou modification (PUT) d'un bon de
/// commande. Un article introuvable se crée à la volée depuis la recherche.
class PurchaseOrderFormScreen extends StatefulWidget {
  const PurchaseOrderFormScreen({super.key, this.order});

  /// `null` = création ; sinon détail complet du bon (statut brouillon).
  final Map<String, dynamic>? order;

  @override
  State<PurchaseOrderFormScreen> createState() =>
      _PurchaseOrderFormScreenState();
}

class _PurchaseOrderFormScreenState extends State<PurchaseOrderFormScreen> {
  final _api = ApiClient.instance;
  final _notes = TextEditingController();

  List<Supplier> _suppliers = [];
  List<Warehouse> _warehouses = [];
  int? _supplierId;
  int? _warehouseId;
  DateTime? _expectedAt;
  final List<_LineDraft> _lines = [];
  bool _loading = true;
  bool _saving = false;

  bool get _isEdit => widget.order != null;

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  Future<void> _init() async {
    final suppliers = await loadSuppliers();
    List<Warehouse> warehouses = [];
    try {
      final res = await _api.dio.get<Map<String, dynamic>>('/warehouses');
      warehouses = (res.data!['data'] as List<dynamic>? ?? const [])
          .map((e) => Warehouse.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {}

    if (!mounted) return;
    setState(() {
      _suppliers = suppliers;
      _warehouses = warehouses;
      if (_isEdit) {
        final order = widget.order!;
        _supplierId = (order['supplier'] as Map?)?['id'] as int?;
        _warehouseId = (order['warehouse'] as Map?)?['id'] as int?;
        _notes.text = order['notes'] as String? ?? '';
        final expected = order['expected_at'] as String?;
        if (expected != null && expected.isNotEmpty) {
          _expectedAt = DateTime.tryParse(expected);
        }
        for (final raw in (order['lines'] as List<dynamic>? ?? const [])) {
          final line = raw as Map<String, dynamic>;
          final product = line['product'] as Map<String, dynamic>? ?? const {};
          if (product['id'] == null) continue;
          _lines.add(_LineDraft(
            productId: product['id'] as int,
            sku: product['sku'] as String? ?? '',
            name: product['name'] as String? ?? '',
            quantity: (line['quantity'] as num?)?.toInt() ?? 1,
            lineId: line['id'] as int?,
          ));
        }
      } else if (warehouses.length == 1) {
        _warehouseId = warehouses.first.id;
      }
      _loading = false;
    });
  }

  void _addProduct(Product product) {
    final existing =
        _lines.where((l) => l.productId == product.id).firstOrNull;
    setState(() {
      if (existing != null) {
        existing.quantity += 1;
      } else {
        _lines.add(_LineDraft(
          productId: product.id,
          sku: product.sku,
          name: product.name,
        ));
      }
    });
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    if (_supplierId == null) {
      showErrorSnack(messenger, 'Choisissez un fournisseur.');
      return;
    }
    if (_warehouseId == null) {
      showErrorSnack(messenger, 'Choisissez un lieu de réception.');
      return;
    }
    if (_lines.isEmpty) {
      showErrorSnack(messenger, 'Ajoutez au moins un article.');
      return;
    }

    setState(() => _saving = true);
    final payload = {
      'supplier_id': _supplierId,
      'warehouse_id': _warehouseId,
      if (_expectedAt != null)
        'expected_at':
            '${_expectedAt!.year}-${_expectedAt!.month.toString().padLeft(2, '0')}-${_expectedAt!.day.toString().padLeft(2, '0')}',
      if (_notes.text.trim().isNotEmpty) 'notes': _notes.text.trim(),
      'lines': [
        for (final line in _lines)
          {'product_id': line.productId, 'quantity': line.quantity},
      ],
    };

    try {
      if (_isEdit) {
        await _api.dio.put<void>(
          '/purchase-orders/${widget.order!['id']}',
          data: payload,
        );
      } else {
        await _api.dio.post<void>('/purchase-orders', data: payload);
      }
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      showErrorSnack(messenger, friendlyError(e));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!context.watch<AuthProvider>().can('purchase.create')) {
      return const NotAllowedView();
    }

    final total = _lines.fold<int>(0, (sum, l) => sum + l.quantity);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit
            ? 'Modifier ${widget.order!['number']}'
            : 'Nouveau bon de commande'),
      ),
      body: _loading
          ? const LoadingView()
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SupplierFilterField(
                  suppliers: _suppliers,
                  selectedId: _supplierId,
                  onChanged: (v) => setState(() => _supplierId = v),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  initialValue: _warehouseId,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Lieu de réception',
                    prefixIcon: Icon(Icons.warehouse_outlined),
                  ),
                  items: [
                    for (final w in _warehouses)
                      DropdownMenuItem(value: w.id, child: Text(w.label)),
                  ],
                  onChanged: (v) => setState(() => _warehouseId = v),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate:
                          _expectedAt ?? DateTime.now().add(const Duration(days: 3)),
                      firstDate: DateTime.now(),
                      lastDate:
                          DateTime.now().add(const Duration(days: 365)),
                    );
                    if (picked != null) setState(() => _expectedAt = picked);
                  },
                  icon: const Icon(Icons.event_rounded),
                  label: Text(
                    _expectedAt == null
                        ? 'Date de livraison attendue (facultatif)'
                        : 'Attendu le ${_expectedAt!.day.toString().padLeft(2, '0')}/${_expectedAt!.month.toString().padLeft(2, '0')}/${_expectedAt!.year}',
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: ProductPickerField(
                      key: ValueKey('po-picker-$_warehouseId'),
                      warehouseId: _warehouseId,
                      allowQuickCreate: true,
                      hintText: 'Ajouter un article (introuvable = créé)…',
                      onSelected: _addProduct,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                if (_lines.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      'Aucune ligne. Recherchez un article ci-dessus ; '
                      's\'il n\'existe pas, il sera créé automatiquement.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ),
                for (final line in _lines)
                  Card(
                    margin: const EdgeInsets.only(bottom: 6),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(line.name,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis),
                                Text(line.sku, style: AppTheme.codeStyle),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: line.quantity > 1
                                ? () => setState(() => line.quantity--)
                                : null,
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          SizedBox(
                            width: 36,
                            child: Text(
                              '${line.quantity}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          IconButton(
                            onPressed: () => setState(() => line.quantity++),
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                          IconButton(
                            onPressed: () =>
                                setState(() => _lines.remove(line)),
                            icon: const Icon(Icons.delete_outline,
                                color: AppTheme.danger),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
                TextField(
                  controller: _notes,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Notes (facultatif)',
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
                      : const Icon(Icons.save_rounded),
                  label: Text(
                    _isEdit
                        ? 'Enregistrer les modifications'
                        : 'Créer le bon ($total unité${total > 1 ? 's' : ''})',
                  ),
                ),
                const SizedBox(height: 32),
              ],
            ),
    );
  }
}
