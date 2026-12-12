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

    // null = the owner backed out; otherwise the (possibly empty) reason.
    final reason = await showDialog<String>(
      context: context,
      builder: (_) => _ReasonDialog(date: date),
    );
    if (reason == null) return;
    try {
      await ref.read(ownerRepositoryProvider).addClosedDate(date, reason);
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
            : ListView(
                children: [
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
                ],
              ),
      ),
    );
  }
}

/// Owns its text controller, so Flutter disposes it only after the dialog's closing animation has finished.
/// (Disposing it right after `showDialog` returns crashed the app: the fading-out TextField still used it.)
class _ReasonDialog extends StatefulWidget {
  const _ReasonDialog({required this.date});

  final DateTime date;

  @override
  State<_ReasonDialog> createState() => _ReasonDialogState();
}

class _ReasonDialogState extends State<_ReasonDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(Formats.of(context).date(widget.date)),
      content: TextField(
        controller: _reason,
        maxLength: 100,
        decoration: InputDecoration(labelText: l10n.reasonLabel),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l10n.cancel)),
        FilledButton(onPressed: () => Navigator.pop(context, _reason.text.trim()), child: Text(l10n.save)),
      ],
    );
  }
}
