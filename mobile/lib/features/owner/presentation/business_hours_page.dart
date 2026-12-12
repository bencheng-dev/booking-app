import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/async_views.dart';
import '../../shops/domain/shop_models.dart';
import '../data/owner_repository.dart';
import 'owner_providers.dart';

class BusinessHoursPage extends ConsumerWidget {
  const BusinessHoursPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shop = ref.watch(ownerShopProvider);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.businessHoursTitle)),
      body: AsyncValueView(
        value: shop,
        data: (shop) => shop == null ? const SizedBox.shrink() : BusinessHoursEditor(initial: shop.businessHours),
      ),
    );
  }
}

class _DayHours {
  _DayHours({required this.open, required this.from, required this.to});

  bool open;
  TimeOfDay from;
  TimeOfDay to;
}

class BusinessHoursEditor extends ConsumerStatefulWidget {
  const BusinessHoursEditor({super.key, required this.initial});

  final List<BusinessHour> initial;

  @override
  ConsumerState<BusinessHoursEditor> createState() => _BusinessHoursEditorState();
}

class _BusinessHoursEditorState extends ConsumerState<BusinessHoursEditor> {
  late final Map<int, _DayHours> _days = {
    for (var d = 1; d <= 7; d++) d: _fromApi(widget.initial.where((h) => h.dayOfWeek == d).firstOrNull),
  };
  bool _saving = false;

  static _DayHours _fromApi(BusinessHour? h) => h == null
      ? _DayHours(open: false, from: const TimeOfDay(hour: 10, minute: 0), to: const TimeOfDay(hour: 18, minute: 0))
      : _DayHours(open: true, from: _parse(h.openTime), to: _parse(h.closeTime));

  static TimeOfDay _parse(String v) =>
      TimeOfDay(hour: int.parse(v.substring(0, 2)), minute: int.parse(v.substring(3, 5)));

  static String _format(TimeOfDay t) => '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  static int _minutes(TimeOfDay t) => t.hour * 60 + t.minute;

  Future<void> _pick(_DayHours day, {required bool start}) async {
    final picked = await showTimePicker(context: context, initialTime: start ? day.from : day.to);
    if (picked != null) setState(() => start ? day.from = picked : day.to = picked);
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final open = _days.entries.where((e) => e.value.open).toList();
    if (open.any((e) => _minutes(e.value.from) >= _minutes(e.value.to))) {
      showMessage(context, l10n.invalidHours);
      return;
    }
    setState(() => _saving = true);
    try {
      await ref.read(ownerRepositoryProvider).replaceBusinessHours([
        for (final e in open)
          BusinessHour(dayOfWeek: e.key, openTime: _format(e.value.from), closeTime: _format(e.value.to)),
      ]);
      ref.invalidate(ownerShopProvider);
      if (!mounted) return;
      showMessage(context, l10n.hoursSaved);
      context.pop();
    } on Object catch (e) {
      if (mounted) showMessage(context, errorMessage(l10n, e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final formats = Formats.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(l10n.businessHoursHint, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
        for (final MapEntry(key: day, value: hours) in _days.entries)
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                children: [
                  SizedBox(width: 90, child: Text(formats.weekday(day))),
                  Switch(value: hours.open, onChanged: (v) => setState(() => hours.open = v)),
                  const Spacer(),
                  if (hours.open) ...[
                    TextButton(onPressed: () => _pick(hours, start: true), child: Text(_format(hours.from))),
                    const Text('–'),
                    TextButton(onPressed: () => _pick(hours, start: false), child: Text(_format(hours.to))),
                  ] else
                    Text(l10n.closedDay),
                ],
              ),
            ),
          ),
        const SizedBox(height: 16),
        FilledButton(onPressed: _saving ? null : _save, child: Text(l10n.save)),
      ],
    );
  }
}
