import 'package:ahmed_tarek_portfolio/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Ahmed Tarek MODU portfolio renders header',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AhmedTarekPortfolio());
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('Ahmed Tarek'), findsWidgets);
  });
}
