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
Pierwszy interfejs demonstracyjny znajduje się w `lib/main.dart`. Pozycje biblioteki są przykładowe. Import, obsługa formatów, trwała baza danych i właściwy czytnik nie są jeszcze zaimplementowane.

## Uruchomienie
Repozytorium wymaga wygenerowania natywnego szkieletu Flutter/Android poleceniem `flutter create . --platforms=android`, a następnie `flutter pub get`. Przed pierwszym wydaniem należy uruchomić analizę, testy i zbudować APK.

## Ostatni etap: prototyp czytnika
- Dodano demonstracyjny ekran czytania w proporcji 9:16.
- Dotknięcie ekranu pokazuje/ukrywa panel sterowania.
- Dodano przyciski poprzednia/następna strona.
- Dodano demonstracyjne karteczki zakładek przy krawędzi i ikonę dodawania zakładki.
- Dodano przełącznik automatycznego przewijania jako element interfejsu; właściwe przewijanie nie jest jeszcze podłączone.
- Kafelki demonstracyjnych publikacji otwierają ekran czytnika.

## Przygotowanie projektu i testów
- Dodano `.gitignore` dla Fluttera, Darta, IDE i lokalnych plików Androida.
- Dodano `analysis_options.yaml` korzystający z `flutter_lints`.
- Dodano pierwszy test widgetu sprawdzający główną nawigację i przycisk „Dodaj pliki”.
- Dodano `docs/ROADMAP.md` z etapami rozwoju aplikacji.
- Dodano `docs/FORMATS_AND_READING.md` z wymaganiami formatów, trybów czytania i oszczędnego renderowania długich obrazów.

## Ważne ograniczenia
- Czytnik pokazuje stronę zastępczą, nie wczytuje jeszcze prawdziwych plików.
- Zakładki są tymczasowo przechowywane tylko w pamięci ekranu.
- Przełącznik automatycznego przewijania jest na razie wizualny.
- Nie wykonano jeszcze `flutter analyze`, `flutter test`, kompilacji ani testów na urządzeniu.
- Test widgetu jest dodany do repozytorium, ale nie został jeszcze uruchomiony.
