import 'package:booking_app/core/l10n/l10n.dart';
import 'package:booking_app/core/l10n/locale_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/pump_app.dart';

// Regression: with a bare Locale('zh'), Flutter's own widgets (date picker etc.) showed Simplified Chinese.
void main() {
  setUpAll(setUpWidgetTests);

  testWidgets('Flutter\'s built-in widgets use Traditional Chinese', (tester) async {
    late BuildContext ctx;
    await pumpApp(
      tester,
      Builder(
        builder: (context) {
          ctx = context;
          return const SizedBox();
        },
      ),
    );

    final material = MaterialLocalizations.of(ctx);
    expect(material.okButtonLabel, '確定', reason: 'Simplified would be 确定');
    expect(material.datePickerHelpText, '選取日期');
    expect(ctx.l10n.navShops, '店家', reason: 'our own texts still load for zh-Hant-TW');
  });

  testWidgets('Japanese uses Japanese for both', (tester) async {
    late BuildContext ctx;
    await pumpApp(
      tester,
      Builder(
        builder: (context) {
          ctx = context;
          return const SizedBox();
        },
      ),
      locale: japanese,
    );

    expect(MaterialLocalizations.of(ctx).cancelButtonLabel, 'キャンセル');
    expect(ctx.l10n.navShops, '店舗');
  });
}
