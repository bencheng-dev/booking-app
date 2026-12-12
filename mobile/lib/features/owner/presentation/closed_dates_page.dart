import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/time/dates.dart';
import '../../../core/widgets/async_views.dart';
import '../data/owner_repository.dart';
import 'owner_providers.dart';

class ClosedDatesPage extends ConsumerWidget {
  const ClosedDatesPage({super.key});

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final today = DateUtils.dateOnly(DateTime.now());
    final date = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (date == null || !context.mounted) return;

    final reason = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(Formats.of(context).date(date)),
        content: TextField(controller: reason, maxLength: 100, decoration: InputDecoration(labelText: l10n.reasonLabel)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l10n.cancel)),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(l10n.save)),
        ],
      ),
    );
    final text = reason.text.trim();
    reason.dispose();
    if (confirmed != true) return;
    try {
      await ref.read(ownerRepositoryProvider).addClosedDate(date, text);
      ref.invalidate(closedDatesProvider);
    } on Object catch (e) {
      if (context.mounted) showMessage(context, errorMessage(l10n, e));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final dates = ref.watch(closedDatesProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.closedDatesTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _add(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.addClosedDate),
      ),
      body: AsyncValueView(
        value: dates,
        onRetry: () => ref.invalidate(closedDatesProvider),
        data: (list) => list.isEmpty
            ? EmptyView(message: l10n.noClosedDates, icon: Icons.event_available)
            : ListView(children: [
                for (final c in list)
                  ListTile(
                    leading: const Icon(Icons.event_busy),
                    title: Text(Formats.of(context).date(parseApiDate(c.date))),
                    subtitle: c.reason.isEmpty ? null : Text(c.reason),
                    trailing: IconButton(
                      tooltip: l10n.delete,
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () async {
                        try {
                          await ref.read(ownerRepositoryProvider).removeClosedDate(c.date);
                          ref.invalidate(closedDatesProvider);
                        } on Object catch (e) {
                          if (context.mounted) showMessage(context, errorMessage(l10n, e));
                        }
                      },
                    ),
                  ),
              ]),
      ),
    );
  }
}
