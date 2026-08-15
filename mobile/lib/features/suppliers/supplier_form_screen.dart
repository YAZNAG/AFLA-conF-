import 'package:flutter/material.dart';

import '../../core/api_client.dart';
import '../../core/widgets.dart';

/// Création / modification d'un fournisseur.
/// POST /suppliers ou PUT /suppliers/{id}.
class SupplierFormScreen extends StatefulWidget {
  const SupplierFormScreen({super.key, this.supplier});

  /// `null` en création.
  final Map<String, dynamic>? supplier;

  @override
  State<SupplierFormScreen> createState() => _SupplierFormScreenState();
}

class _SupplierFormScreenState extends State<SupplierFormScreen> {
  final _api = ApiClient.instance;
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _code;
  late final TextEditingController _name;
  late final TextEditingController _contact;
  late final TextEditingController _phone;
  late final TextEditingController _email;
  late final TextEditingController _address;
  late final TextEditingController _city;
  late final TextEditingController _ice;
  bool _isActive = true;
  bool _saving = false;

  bool get _isEdit => widget.supplier != null;

  @override
  void initState() {
    super.initState();
    final s = widget.supplier ?? const <String, dynamic>{};
    _code = TextEditingController(text: s['code'] as String? ?? '');
    _name = TextEditingController(text: s['name'] as String? ?? '');
    _contact = TextEditingController(text: s['contact_name'] as String? ?? '');
    _phone = TextEditingController(text: s['phone'] as String? ?? '');
    _email = TextEditingController(text: s['email'] as String? ?? '');
    _address = TextEditingController(text: s['address'] as String? ?? '');
    _city = TextEditingController(text: s['city'] as String? ?? '');
    _ice = TextEditingController(text: s['ice'] as String? ?? '');
    _isActive = s['is_active'] != false;
  }

  @override
  void dispose() {
    for (final c in [_code, _name, _contact, _phone, _email, _address, _city, _ice]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _saving = true);

    String? nullIfEmpty(TextEditingController c) =>
        c.text.trim().isEmpty ? null : c.text.trim();

    final payload = {
      'code': _code.text.trim(),
      'name': _name.text.trim(),
      'contact_name': nullIfEmpty(_contact),
      'phone': nullIfEmpty(_phone),
      'email': nullIfEmpty(_email),
      'address': nullIfEmpty(_address),
      'city': nullIfEmpty(_city),
      'ice': nullIfEmpty(_ice),
      'is_active': _isActive,
    };

    try {
      if (_isEdit) {
        await _api.dio.put<void>(
          '/suppliers/${widget.supplier!['id']}',
          data: payload,
        );
      } else {
        await _api.dio.post<void>('/suppliers', data: payload);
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
        title: Text(_isEdit ? 'Modifier le fournisseur' : 'Nouveau fournisseur'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _code,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(labelText: 'Code *'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Code obligatoire' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nom *'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Nom obligatoire' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _contact,
              decoration: const InputDecoration(labelText: 'Contact'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Téléphone'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _address,
              decoration: const InputDecoration(labelText: 'Adresse'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _city,
              decoration: const InputDecoration(labelText: 'Ville'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _ice,
              decoration: const InputDecoration(labelText: 'ICE'),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              value: _isActive,
              onChanged: (v) => setState(() => _isActive = v),
              title: const Text('Fournisseur actif'),
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              style: FilledButton.styleFrom(minimumSize: const Size(0, 52)),
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.save_rounded),
              label: Text(_isEdit ? 'Enregistrer' : 'Créer le fournisseur'),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
