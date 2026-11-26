import 'package:flutter_test/flutter_test.dart';
import 'package:tp5/main.dart';

void main() {
  testWidgets('products can be added, viewed, and cleared', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MiniShopApp());

    expect(find.text('Téléphone'), findsOneWidget);
    expect(find.text('1200 DT'), findsOneWidget);

    await tester.tap(find.text('Téléphone'));
    await tester.pump();
    expect(find.text('Téléphone ajouté à la liste'), findsOneWidget);

    await tester.tap(find.byTooltip('Produits ajoutés'));
    await tester.pumpAndSettle();
    expect(find.text('Téléphone'), findsOneWidget);
    expect(find.text('1200 DT'), findsOneWidget);

    await tester.tap(find.text('Vider la liste'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Aucun produit ajouté'), findsOneWidget);
    expect(find.text('La liste a été vidée'), findsOneWidget);
  });
}
