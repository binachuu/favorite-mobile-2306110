import 'package:flutter_test/flutter_test.dart';
import 'package:nyunyu/main.dart';
import 'package:nyunyu/providers/favorite_provider.dart';
import 'package:nyunyu/providers/product_provider.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('Home page smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ProductProvider()),
          ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        ],
        child: const MyApp(),
      ),
    );

    expect(find.text('Product Catalog'), findsOneWidget);
  });
}
