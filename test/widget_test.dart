import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_06_4243250020/main.dart';

void main() {
  testWidgets('Menampilkan daftar destinasi dan membuka halaman detail',
      (WidgetTester tester) async {
    await tester.pumpWidget(const WisataSumutApp());
    await tester.pumpAndSettle();

    expect(find.text('Danau Toba & Pulau Samosir'), findsOneWidget);

    await tester.tap(find.text('Danau Toba & Pulau Samosir'));
    await tester.pumpAndSettle();

    expect(find.text('Kabupaten Samosir'), findsOneWidget);
  });
}