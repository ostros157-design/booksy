# Booksy: postęp projektu

## Założenia
- Darmowy czytnik na Androida, tworzony we Flutterze.
- Ciemny fiolet, dolna nawigacja: Główna, Biblioteka, Zakładki, Ustawienia.
- Biblioteka: okładka po lewej, tytuł obok i postęp pod tytułem.
- Czytnik: ciemne tło, zachowanie proporcji, orientacja pionowa/pozioma i automatyczna na telefonach/tabletach.
- Docelowe formaty: PDF, EPUB, JPG, PNG, WEBP, CBZ, CBR, ZIP.
- Import ręczny i skanowanie wybranych folderów.
- Zakładki jako karteczki przypięte do fragmentu lub miejsca na stronie.
- Automatyczny zapis postępu i opcjonalne kopie zapasowe.

## Stan
Pierwszy interfejs demonstracyjny został dodany w `lib/main.dart`. Pozycje biblioteki są przykładowe. Import, obsługa formatów, trwała baza danych i właściwy czytnik nie są jeszcze zaimplementowane.

## Uruchomienie
Repozytorium wymaga wygenerowania natywnego szkieletu Flutter/Android poleceniem `flutter create . --platforms=android`, a następnie `flutter pub get` i `flutter run`.
