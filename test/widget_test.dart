import 'package:flutter_test/flutter_test.dart';
import 'package:tugaspert3/main.dart';

void main() {
  testWidgets('App can be built', (WidgetTester tester) async {
    await tester.pumpWidget(const DoctorApp());
    expect(find.byType(DoctorApp), findsOneWidget);
  });
}