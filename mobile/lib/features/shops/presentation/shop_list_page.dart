import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/redirect.dart';
import '../../../core/widgets/async_views.dart';
import 'shop_providers.dart';

class ShopListPage extends ConsumerStatefulWidget {
  const ShopListPage({super.key});

  @override
  ConsumerState<ShopListPage> createState() => _ShopListPageState();
}

class _ShopListPageState extends ConsumerState<ShopListPage> {
  String _keyword = '';
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  /// Waits until the user stops typing for 300 ms, instead of calling the API on every keystroke.
  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () => setState(() => _keyword = value.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final shops = ref.watch(shopSearchProvider(_keyword));
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navShops)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: l10n.searchHint,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
              onChanged: _onSearchChanged,
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.refresh(shopSearchProvider(_keyword).future),
              child: AsyncValueView(
                value: shops,
                onRetry: () => ref.invalidate(shopSearchProvider(_keyword)),
                data: (page) => page.items.isEmpty
                    ? ListView(
                        children: [SizedBox(height: 300, child: EmptyView(message: l10n.noShops))],
                      )
                    : ListView.builder(
                        itemCount: page.items.length,
                        itemBuilder: (context, i) {
                          final shop = page.items[i];
                          return Card(
                            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            child: ListTile(
                              title: Text(shop.name),
                              subtitle: Text(
                                '${shop.address}\n${shop.description}',
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                              isThreeLine: true,
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => context.go('${Routes.shops}/${shop.id}'),
                            ),
                          );
                        },
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
