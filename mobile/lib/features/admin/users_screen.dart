import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/api_client.dart';
import '../../core/auth_provider.dart';
import '../../core/theme.dart';
import '../../core/widgets.dart';
import '../../models/admin_user.dart';
import 'admin_common.dart';
import 'user_form_screen.dart';
import 'user_permissions_screen.dart';

/// Utilisateurs : liste + création/modification + activation + permissions.
class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final _api = ApiClient.instance;

  List<AdminUser> _users = [];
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
      final res = await _api.dio.get<Map<String, dynamic>>(
        '/users',
        queryParameters: {'per_page': 100},
      );
      final data = res.data!['data'] as List<dynamic>? ?? [];
      if (!mounted) return;
      setState(() {
        _users = data
            .map((e) => AdminUser.fromJson(e as Map<String, dynamic>))
            .toList();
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

  Future<void> _toggle(AdminUser user) async {
    final confirmed = await confirmAction(
      context,
      icon: user.isActive ? Icons.person_off_rounded : Icons.person_rounded,
      title: user.isActive ? 'Désactiver' : 'Réactiver',
      message:
          '${user.isActive ? 'Désactiver' : 'Réactiver'} le compte de ${user.name} ?',
      confirmLabel: user.isActive ? 'Désactiver' : 'Réactiver',
      confirmColor: user.isActive ? AppTheme.danger : AppTheme.success,
    );
    if (!confirmed || !mounted) return;
    try {
      await _api.dio.patch<void>('/users/${user.id}/toggle');
      if (!mounted) return;
      showSuccessMessage(context, 'Compte mis à jour.');
      _load();
    } catch (e) {
      if (!mounted) return;
      showFailureMessage(context, friendlyError(e));
    }
  }

  Future<void> _openForm({AdminUser? user}) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => UserFormScreen(user: user)),
    );
    if (changed == true) _load();
  }

  Future<void> _openPermissions(AdminUser user) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => UserPermissionsScreen(user: user)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    if (!auth.can('user.view')) return const NotAllowedView();

    return Scaffold(
      appBar: AppBar(title: const Text('Utilisateurs')),
      floatingActionButton: auth.can('user.create')
          ? FloatingActionButton.extended(
              onPressed: () => _openForm(),
              icon: const Icon(Icons.person_add_rounded),
              label: const Text('Inviter'),
            )
          : null,
      body: _loading
          ? const LoadingView()
          : _error != null
              ? ErrorView(message: _error!, onRetry: _load)
              : RefreshIndicator(
                  onRefresh: _load,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(top: 8, bottom: 88),
                    itemCount: _users.length,
                    itemBuilder: (context, index) {
                      final user = _users[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 4),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    backgroundColor: user.isActive
                                        ? AppTheme.brandSoft
                                        : AppTheme.skeleton,
                                    child: Text(
                                      user.name.isEmpty
                                          ? '?'
                                          : user.name[0].toUpperCase(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: user.isActive
                                            ? AppTheme.brand
                                            : AppTheme.textFaint,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(user.name,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w600)),
                                        Text(user.email,
                                            style: const TextStyle(
                                                fontSize: 12,
                                                color: AppTheme.textMuted)),
                                        Text(
                                          [
                                            user.rolesLabel,
                                            if (user.warehouseLabel != null)
                                              user.warehouseLabel!,
                                          ].join(' · '),
                                          style: const TextStyle(
                                              fontSize: 12,
                                              color: AppTheme.textMuted),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (!user.isActive)
                                    const StatusBadge(
                                        label: 'Désactivé',
                                        color: AppTheme.danger)
                                  else if (user.invited)
                                    const StatusBadge(
                                        label: 'Invité',
                                        color: AppTheme.warning),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 4,
                                children: [
                                  if (auth.can('user.update'))
                                    TextButton.icon(
                                      onPressed: () => _openForm(user: user),
                                      icon: const Icon(Icons.edit_outlined,
                                          size: 18),
                                      label: const Text('Modifier'),
                                    ),
                                  if (auth.can('user.manage_permissions'))
                                    TextButton.icon(
                                      onPressed: () => _openPermissions(user),
                                      icon: const Icon(Icons.key_rounded,
                                          size: 18),
                                      label: const Text('Permissions'),
                                    ),
                                  if (auth.can('user.deactivate'))
                                    TextButton.icon(
                                      onPressed: () => _toggle(user),
                                      style: TextButton.styleFrom(
                                        foregroundColor: user.isActive
                                            ? AppTheme.danger
                                            : AppTheme.success,
                                      ),
                                      icon: Icon(
                                        user.isActive
                                            ? Icons.person_off_outlined
                                            : Icons.person_outlined,
                                        size: 18,
                                      ),
                                      label: Text(user.isActive
                                          ? 'Désactiver'
                                          : 'Réactiver'),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
