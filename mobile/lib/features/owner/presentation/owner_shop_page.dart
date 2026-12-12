import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/redirect.dart';
import '../../../core/widgets/async_views.dart';
import '../../shops/domain/shop_models.dart';
import '../data/owner_repository.dart';
import '../domain/owner_models.dart';
import 'owner_providers.dart';

class OwnerShopPage extends ConsumerWidget {
  const OwnerShopPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final shop = ref.watch(ownerShopProvider);
    return Scaffold(
      appBar: AppBar(title: Text(shop.value == null ? l10n.createShopTitle : l10n.editShopTitle)),
      body: AsyncValueView(
        value: shop,
        onRetry: () => ref.invalidate(ownerShopProvider),
        data: (shop) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (shop != null) ...[
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.schedule),
                      title: Text(l10n.businessHoursTitle),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.go('${Routes.ownerShop}/hours'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.event_busy),
                      title: Text(l10n.closedDatesTitle),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => context.go('${Routes.ownerShop}/closed-dates'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
            ShopForm(initial: shop),
          ],
        ),
      ),
    );
  }
}

/// Create (initial == null) or edit the shop.
class ShopForm extends ConsumerStatefulWidget {
  const ShopForm({super.key, required this.initial});

  final ShopDetail? initial;

  @override
  ConsumerState<ShopForm> createState() => _ShopFormState();
}

class _ShopFormState extends ConsumerState<ShopForm> {
  static const timezones = ['Asia/Taipei', 'Asia/Tokyo'];
  static const slotLengths = [15, 30, 45, 60, 90, 120];

  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.initial?.name);
  late final _description = TextEditingController(text: widget.initial?.description);
  late final _address = TextEditingController(text: widget.initial?.address);
  late final _phone = TextEditingController(text: widget.initial?.phone);
  late String _timezone = widget.initial?.timezone ?? timezones.first;
  late int _slotMinutes = widget.initial?.slotMinutes ?? 60;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_name, _description, _address, _phone]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final l10n = context.l10n;
    final input = ShopInput(
      name: _name.text.trim(),
      description: _description.text.trim(),
      address: _address.text.trim(),
      phone: _phone.text.trim(),
      timezone: _timezone,
      slotMinutes: _slotMinutes,
    );
    setState(() => _saving = true);
    try {
      final repo = ref.read(ownerRepositoryProvider);
      widget.initial == null ? await repo.createShop(input) : await repo.updateShop(input);
      ref.invalidate(ownerShopProvider);
      if (mounted) showMessage(context, l10n.shopSaved);
    } on Object catch (e) {
      if (mounted) showMessage(context, errorMessage(l10n, e));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String? required(String? v) => (v == null || v.trim().isEmpty) ? l10n.validationRequired : null;
    InputDecoration deco(String label) => InputDecoration(labelText: label, border: const OutlineInputBorder());

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          TextFormField(controller: _name, decoration: deco(l10n.shopName), maxLength: 100, validator: required),
          TextFormField(controller: _description, decoration: deco(l10n.shopDescription), maxLength: 1000, maxLines: 3),
          TextFormField(controller: _address, decoration: deco(l10n.shopAddress), maxLength: 200, validator: required),
          TextFormField(
            controller: _phone,
            decoration: deco(l10n.shopPhone),
            maxLength: 30,
            keyboardType: TextInputType.phone,
            validator: required,
          ),
          DropdownButtonFormField<String>(
            initialValue: _timezone,
            decoration: deco(l10n.timezone),
            items: [
              DropdownMenuItem(value: timezones[0], child: Text(l10n.timezoneTaipei)),
              DropdownMenuItem(value: timezones[1], child: Text(l10n.timezoneTokyo)),
            ],
            onChanged: (v) => setState(() => _timezone = v!),
          ),
          DropdownButtonFormField<int>(
            initialValue: _slotMinutes,
            decoration: deco(l10n.slotLength),
            items: [for (final m in slotLengths) DropdownMenuItem(value: m, child: Text(l10n.minutes(m)))],
            onChanged: (v) => setState(() => _slotMinutes = v!),
          ),
          const SizedBox(height: 8),
          FilledButton(onPressed: _saving ? null : _save, child: Text(l10n.save)),
        ],
      ),
    );
  }
}
