import 'package:flutter/material.dart';

import '../../core/api_client.dart';
import '../../core/widgets.dart';

/// Création (POST /products) ou modification (PUT /products/{id}) d'un
/// article. En création, la référence est proposée automatiquement mais
/// reste modifiable.
class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({super.key, this.product});

  /// `null` = création.
  final Map<String, dynamic>? product;

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _api = ApiClient.instance;
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _sku;
  late final TextEditingController _name;
  late final TextEditingController _barcode;
  late final TextEditingController _costPrice;
  late final TextEditingController _salePrice;
  late final TextEditingController _minStock;

  List<Map<String, dynamic>> _categories = [];
  int? _categoryId;
  bool _isActive = true;
  bool _saving = false;
  bool _loading = true;

  bool get _isEdit => widget.product != null;

  @override
  void initState() {
    super.initState();
    final p = widget.product ?? const <String, dynamic>{};
    _sku = TextEditingController(text: p['sku'] as String? ?? '');
    _name = TextEditingController(text: p['name'] as String? ?? '');
    _barcode = TextEditingController(text: p['barcode'] as String? ?? '');
    _costPrice = TextEditingController(
        text: p['cost_price'] != null ? '${p['cost_price']}' : '');
    _salePrice = TextEditingController(
        text: p['sale_price'] != null ? '${p['sale_price']}' : '');
    _minStock = TextEditingController(
        text: p['min_stock'] != null ? '${p['min_stock']}' : '');
    _categoryId = (p['category'] as Map?)?['id'] as int?;
    _isActive = p['is_active'] != false;
    _init();
  }

  Future<void> _init() async {
    try {
      final res = await _api.dio.get<Map<String, dynamic>>(
        '/categories',
        queryParameters: {'per_page': 200},
      );
      final data = res.data!['data'] as List<dynamic>? ?? [];
      if (!mounted) return;
      setState(() {
        _categories = data.cast<Map<String, dynamic>>();
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    for (final c in [_sku, _name, _barcode, _costPrice, _salePrice, _minStock]) {
      c.dispose();
    }
    super.dispose();
  }

  double? _num(TextEditingController c) =>
      double.tryParse(c.text.trim().replaceAll(',', '.'));

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    if (_categoryId == null) {
      showErrorSnack(messenger, 'Choisissez une catégorie.');
      return;
    }

    setState(() => _saving = true);
    final payload = {
      'sku': _sku.text.trim(),
      'name': _name.text.trim(),
      'category_id': _categoryId,
      if (_barcode.text.trim().isNotEmpty) 'barcode': _barcode.text.trim(),
      if (_num(_costPrice) != null) 'cost_price': _num(_costPrice),
      if (_num(_salePrice) != null) 'sale_price': _num(_salePrice),
      if (int.tryParse(_minStock.text.trim()) != null)
        'min_stock': int.parse(_minStock.text.trim()),
      'is_active': _isActive,
    };

    try {
      if (_isEdit) {
        await _api.dio
            .put<void>('/products/${widget.product!['id']}', data: payload);
      } else {
        await _api.dio.post<void>('/products', data: payload);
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
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Modifier l\'article' : 'Nouvel article'),
      ),
      body: _loading
          ? const LoadingView()
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextFormField(
                    controller: _name,
                    decoration:
                        const InputDecoration(labelText: 'Désignation *'),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Nom obligatoire'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _sku,
                    textCapitalization: TextCapitalization.characters,
                    decoration:
                        const InputDecoration(labelText: 'Référence (SKU) *'),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? 'Référence obligatoire'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: _categoryId,
                    isExpanded: true,
                    decoration:
                        const InputDecoration(labelText: 'Catégorie *'),
                    items: [
                      for (final c in _categories)
                        DropdownMenuItem(
                          value: c['id'] as int,
                          child: Text(c['name'] as String? ?? ''),
                        ),
                    ],
                    onChanged: (v) => setState(() => _categoryId = v),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _barcode,
                    decoration:
                        const InputDecoration(labelText: 'Code-barres'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _costPrice,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration: const InputDecoration(
                              labelText: 'Prix d\'achat (DH)'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _salePrice,
                          keyboardType: const TextInputType.numberWithOptions(
                              decimal: true),
                          decoration: const InputDecoration(
                              labelText: 'Prix de vente (DH)'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _minStock,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                        labelText: 'Seuil d\'alerte stock'),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    value: _isActive,
                    onChanged: (v) => setState(() => _isActive = v),
                    title: const Text('Article actif'),
                    contentPadding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _saving ? null : _save,
                    style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 52)),
                    icon: _saving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.save_rounded),
                    label:
                        Text(_isEdit ? 'Enregistrer' : 'Créer l\'article'),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
    );
  }
}
