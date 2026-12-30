import 'package:booksy/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Booksy displays its main navigation and home actions',
      (tester) async {
    await tester.pumpWidget(const BooksyApp());

    expect(find.text('Główna'), findsOneWidget);
    expect(find.text('Biblioteka'), findsOneWidget);
    expect(find.text('Zakładki'), findsOneWidget);
    expect(find.text('Ustawienia'), findsOneWidget);
    expect(find.text('Dodaj pliki'), findsOneWidget);
  });
}
