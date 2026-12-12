import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../auth/domain/auth_models.dart';
import '../../auth/presentation/auth_controller.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final user = ref.watch(authControllerProvider).value?.user;
    final chosen = ref.watch(localeProvider);

    Widget languageOption(String label, Locale? locale) => ListTile(
      title: Text(label),
      trailing: chosen?.languageCode == locale?.languageCode ? const Icon(Icons.check) : null,
      onTap: () => ref.read(localeProvider.notifier).set(locale),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        children: [
          if (user != null)
            ListTile(
              leading: CircleAvatar(child: Icon(user.role == UserRole.owner ? Icons.store : Icons.person)),
              title: Text(user.displayName),
              subtitle: Text('${user.email}\n${user.role == UserRole.owner ? l10n.roleOwner : l10n.roleCustomer}'),
              isThreeLine: true,
            ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(l10n.language, style: Theme.of(context).textTheme.titleSmall),
          ),
          languageOption(l10n.languageSystem, null),
          // Language names are written in their own language on purpose.
          languageOption('繁體中文', traditionalChinese),
          languageOption('日本語', japanese),
          const Divider(),
          if (user?.role == UserRole.customer)
            ListTile(leading: const Icon(Icons.notifications_outlined), title: Text(l10n.reminderInfo)),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(l10n.logout),
            onTap: () => ref.read(authControllerProvider.notifier).logout(),
          ),
        ],
      ),
    );
  }
}
