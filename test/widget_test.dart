import 'package:flutter_test/flutter_test.dart';
import 'package:petfast/main.dart';
import 'package:petfast/services/store_controller.dart';

void main() {
  testWidgets('PetfastApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(PetfastApp(store: StoreController.instance));
    expect(find.byType(PetfastApp), findsOneWidget);
  });
}