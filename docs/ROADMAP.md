# Booksy: plan rozwoju

Booksy to darmowy, offline-first czytnik na Androida, tworzony we Flutterze.
Ten dokument opisuje kolejność prac. Funkcje oznaczone jako planowane nie są
jeszcze zaimplementowane.

## Etap 1: stabilna baza projektu
- [x] Pierwszy interfejs z dolną nawigacją.
- [x] Demonstracyjna biblioteka i ekran czytnika.
- [x] Podstawowa konfiguracja analizy Dart.
- [x] Pierwszy test widgetu.
- [ ] Wygenerowanie natywnego projektu Android przez `flutter create . --platforms=android`.
- [ ] Uruchomienie `flutter pub get`, `flutter analyze` i `flutter test`.
- [ ] Pierwsza kompilacja debug APK i sprawdzenie na telefonie.

## Etap 2: biblioteka i import
- [ ] Import wielu plików przez systemowy picker Androida.
- [ ] Obsługa importu folderów z uprawnieniami SAF.
- [ ] Modele publikacji i lokalna baza danych.
- [ ] Wykrywanie okładek, duplikatów i metadanych.
- [ ] Wyszukiwanie, sortowanie, kolekcje i oznaczanie jako przeczytane.
- [ ] Automatyczne skanowanie wyłącznie folderów wybranych przez użytkownika.

## Etap 3: właściwy czytnik
- [ ] Odczyt i nawigacja po obrazach oraz archiwach CBZ/ZIP.
- [ ] Odczyt PDF i EPUB.
- [ ] Tryb stron oraz pionowe przewijanie długich komiksów i webtoonów.
- [ ] Zachowanie proporcji, czarne marginesy i obsługa orientacji.
- [ ] Oszczędne dekodowanie długich obrazów, bez ładowania całej bitmapy do RAM.
- [ ] Ustawienia czytania osobno dla każdej publikacji.

## Etap 4: postęp i organizacja
- [ ] Automatyczny zapis pozycji czytania.
- [ ] Trwałe zakładki i karteczki z notatkami.
- [ ] Wyszukiwanie w tekście, notatki i ulubione.
- [ ] Statystyki czytania.
- [ ] Eksport i przywracanie kopii zapasowej.

## Etap 5: dopracowanie i wydanie
- [ ] Ustawienia motywu, kolorów akcentu i trybu nocnego.
- [ ] Testy na telefonach i tabletach.
- [ ] Testy dużych plików oraz długich obrazów.
- [ ] Kontrola dostępności, wydajności i stabilności.
- [ ] Wydanie APK.

## Zasady projektu
- Android jako jedyna platforma docelowa.
- Flutter/Dart, bez płatnych usług wymaganych do podstawowego czytania.
- Biblioteka i postęp działają lokalnie, offline.
- Nie deklarujemy obsługi formatu, dopóki nie przejdzie testów na rzeczywistych plikach.
- Duże obrazy muszą być renderowane fragmentami lub w inny sposób ograniczający zużycie pamięci.
