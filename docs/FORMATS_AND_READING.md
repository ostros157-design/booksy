# Formaty plików i sposób czytania

## Docelowe formaty

| Format | Zastosowanie | Planowany sposób czytania |
| --- | --- | --- |
| PDF | Książki, dokumenty i komiksy | Nawigacja po stronach |
| EPUB | Książki z tekstem | Tekst przepływowy z regulacją czcionki |
| JPG, PNG, WEBP | Pojedyncze strony i obrazy | Widok strony lub długa plansza |
| CBZ, ZIP | Zestawy stron w archiwum | Kolejne obrazy jako strony |
| CBR | Komiksy w archiwum RAR | Odczyt po dobraniu biblioteki obsługującej RAR |

Lista jest celem projektu, a nie deklaracją, że wszystkie formaty już działają.

## Tryby czytania

- **Strony:** książki, PDF-y i tradycyjne komiksy.
- **Pionowe przewijanie:** webtoony i bardzo długie plansze.
- **Orientacja:** automatyczna, pionowa lub pozioma.
- **Proporcje:** zachowujemy oryginalne proporcje obrazu. Niewykorzystane obszary pozostają czarne.
- **Sterowanie:** dotknięcie czarnego marginesu pokazuje lub ukrywa kontrolki i zakładki.

## Długie obrazy i pamięć

Nie wolno zakładać, że cała długa plansza może zostać bezpiecznie zdekodowana do jednej bitmapy.
Implementacja powinna:
1. Odczytywać wymiary i metadane obrazu przed pełnym dekodowaniem.
2. Używać dekodowania z ograniczeniem rozmiaru lub renderowania fragmentów.
3. Ładować tylko widoczne i najbliższe fragmenty podczas przewijania.
4. Zwolnić nieużywane bufory i kontrolować cache.
5. Testować pliki o dużych wymiarach i rozmiarach na urządzeniach z ograniczoną pamięcią.

Szczególnym przypadkiem są bardzo długie pojedyncze obrazy, np. wydania komiksów
zapisane jako jedna plansza. Nie można ich traktować wyłącznie jak zwykłych stron.

## Zakładki i postęp

- W EPUB zakładka powinna wskazywać stabilną pozycję w treści, a nie tylko numer strony.
- W PDF i komiksach zakładka wskazuje stronę oraz opcjonalne współrzędne miejsca.
- W długim obrazie zakładka wskazuje pozycję przewijania lub współrzędne fragmentu.
- Postęp i ustawienia czytania zapisujemy osobno dla każdej publikacji.
