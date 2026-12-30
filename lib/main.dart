import 'package:flutter/material.dart';

void main() => runApp(const BooksyApp());

const bg = Color(0xFF100D18);
const panel = Color(0xFF1B1626);
const panel2 = Color(0xFF292238);
const accent = Color(0xFFA78BFA);
const muted = Color(0xFFAAA3B8);

class BooksyApp extends StatelessWidget {
  const BooksyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Booksy',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: accent, surface: panel),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: panel,
        indicatorColor: accent.withValues(alpha: .18),
      ),
    ),
    home: const MainShell(),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int index = 0;
  static const pages = [HomePage(), LibraryPage(), BookmarksPage(), SettingsPage()];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: IndexedStack(index: index, children: pages)),
    bottomNavigationBar: NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (v) => setState(() => index = v),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Główna'),
        NavigationDestination(icon: Icon(Icons.library_books_outlined), selectedIcon: Icon(Icons.library_books), label: 'Biblioteka'),
        NavigationDestination(icon: Icon(Icons.bookmark_border), selectedIcon: Icon(Icons.bookmark), label: 'Zakładki'),
        NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'Ustawienia'),
      ],
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Header('Booksy', 'Twoje miejsce do czytania'),
      const SizedBox(height: 22),
      FilledButton.icon(
        onPressed: () => notice(context, 'Import plików'),
        icon: const Icon(Icons.add),
        label: const Text('Dodaj pliki'),
        style: FilledButton.styleFrom(backgroundColor: accent, foregroundColor: bg, minimumSize: const Size.fromHeight(52)),
      ),
      const SizedBox(height: 28),
      const SectionTitle('Kontynuuj czytanie'),
      const SizedBox(height: 12),
      BookTile(title: 'Przykładowa manga', subtitle: 'Ostatnio czytane • Strona 42', progress: .65, color: const Color(0xFF51406D), icon: Icons.auto_stories, onTap: () => openReader(context)),
      const SizedBox(height: 24),
      const SectionTitle('Twoje kolekcje'),
      const SizedBox(height: 12),
      const Wrap(spacing: 8, runSpacing: 8, children: [
        CollectionChip('Do przeczytania', Icons.schedule),
        CollectionChip('Mangi', Icons.menu_book),
        CollectionChip('Ulubione', Icons.favorite_border),
      ]),
    ],
  );
}

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      const Header('Biblioteka', 'Twoje książki, mangi i komiksy'),
      const SizedBox(height: 18),
      TextField(decoration: InputDecoration(
        hintText: 'Szukaj w bibliotece',
        prefixIcon: const Icon(Icons.search),
        filled: true, fillColor: panel,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      )),
      const SizedBox(height: 12),
      Row(children: [
        const Expanded(child: Text('Ostatnio czytane', style: TextStyle(color: muted))),
        TextButton.icon(onPressed: () => notice(context, 'Sortowanie'), icon: const Icon(Icons.sort), label: const Text('Sortuj')),
      ]),
      BookTile(title: 'Przykładowa manga', subtitle: 'Manga • 42 / 64 strony', progress: .65, color: const Color(0xFF51406D), icon: Icons.auto_stories, onTap: () => openReader(context)),
      BookTile(title: 'Przykładowy komiks', subtitle: 'Komiks • 18 / 90 stron', progress: .20, color: const Color(0xFF405A63), icon: Icons.burst_mode, onTap: () => openReader(context)),
      BookTile(title: 'Przykładowa książka', subtitle: 'EPUB • 120 / 300 stron', progress: .40, color: const Color(0xFF66513E), icon: Icons.menu_book, onTap: () => openReader(context)),
      const SizedBox(height: 8),
      const Text('Pozycje demonstracyjne. Import i odczyt plików zostaną dodane w kolejnych etapach.', style: TextStyle(color: muted, fontSize: 12)),
    ],
  );
}

class BookmarksPage extends StatelessWidget {
  const BookmarksPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: const [
    Header('Zakładki', 'Twoje zapisane miejsca'),
    SizedBox(height: 18),
    CardPanel(child: Column(children: [
      Icon(Icons.bookmark_added_outlined, size: 40, color: accent),
      SizedBox(height: 10),
      Text('Karteczki z zakładkami', style: TextStyle(fontWeight: FontWeight.w700)),
      SizedBox(height: 6),
      Text('Zapisuj konkretne miejsce na stronie lub fragment tekstu. Twoje karteczki pojawią się tutaj.', textAlign: TextAlign.center, style: TextStyle(color: muted, height: 1.4)),
    ])),
  ]);
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: const [
    Header('Ustawienia', 'Dostosuj Booksy do siebie'),
    SizedBox(height: 18),
    SettingsGroup(title: 'Wygląd', items: [
      SettingData(Icons.palette_outlined, 'Kolor akcentu', 'Stonowane kolory, szary i grafitowy'),
      SettingData(Icons.dark_mode_outlined, 'Tryb nocny', 'Ciemny motyw i harmonogram'),
    ]),
    SizedBox(height: 14),
    SettingsGroup(title: 'Czytnik', items: [
      SettingData(Icons.screen_rotation_outlined, 'Orientacja ekranu', 'Automatyczna, pionowa lub pozioma'),
      SettingData(Icons.text_fields, 'Tekst EPUB', 'Rozmiar, krój i odstępy'),
      SettingData(Icons.speed, 'Automatyczne przewijanie', 'Prędkość i sterowanie'),
    ]),
    SizedBox(height: 14),
    SettingsGroup(title: 'Biblioteka i dane', items: [
      SettingData(Icons.folder_open_outlined, 'Skanowane foldery', 'Automatyczne wykrywanie nowych plików'),
      SettingData(Icons.backup_outlined, 'Kopie zapasowe', 'Zapis i przywracanie biblioteki oraz postępu'),
    ]),
  ]);
}


void openReader(BuildContext context) {
  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReaderScreen()));
}

class ReaderScreen extends StatefulWidget {
  const ReaderScreen({super.key});
  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  bool controlsVisible = false;
  bool autoScroll = false;
  int page = 42;
  final List<int> bookmarks = [12, 27];
  final ScrollController scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  void toggleControls() => setState(() => controlsVisible = !controlsVisible);

  void addBookmark() {
    setState(() {
      if (!bookmarks.contains(page)) bookmarks.add(page);
      controlsVisible = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Zapisano miejsce: strona $page')),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    body: SafeArea(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: toggleControls,
        child: Stack(
          children: [
            Center(
              child: AspectRatio(
                aspectRatio: 9 / 16,
                child: Container(
                  color: const Color(0xFFF0EBDD),
                  padding: const EdgeInsets.all(22),
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      children: [
                        const SizedBox(height: 26),
                        const Text('BOOKSY • PODGLĄD CZYTNIKA', style: TextStyle(color: Color(0xFF77716A), fontSize: 10, letterSpacing: 1.2)),
                        const SizedBox(height: 28),
                        Container(height: 230, decoration: BoxDecoration(color: const Color(0xFFB8A9C9), borderRadius: BorderRadius.circular(4)), child: const Center(child: Icon(Icons.auto_stories, color: Color(0xFF51406D), size: 74))),
                        const SizedBox(height: 24),
                        const Text('Przykładowa strona', style: TextStyle(color: Color(0xFF29242F), fontSize: 23, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        const Text('To jest demonstracyjny widok czytnika. Właściwe renderowanie stron PDF, EPUB, mang i komiksów zostanie podłączone w kolejnych etapach.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF514B56), height: 1.6, fontSize: 14)),
                        const SizedBox(height: 30),
                        const Text('Dotknij czarnego marginesu, aby wyświetlić menu i karteczki.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF77716A), fontSize: 11)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            if (controlsVisible) ...[
              Positioned(
                top: 10, left: 10, right: 10,
                child: Row(children: [
                  IconButton.filledTonal(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
                  const SizedBox(width: 8),
                  const Expanded(child: Text('Przykładowa manga', style: TextStyle(fontWeight: FontWeight.w600))),
                  IconButton.filledTonal(onPressed: addBookmark, icon: const Icon(Icons.bookmark_add_outlined)),
                ]),
              ),
              Positioned(
                left: 8, top: 90, bottom: 90,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (final saved in bookmarks)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: GestureDetector(
                          onTap: () => setState(() { page = saved; controlsVisible = false; }),
                          child: Container(
                            width: 34, height: 48,
                            decoration: BoxDecoration(color: const Color(0xFFFFE59A), borderRadius: BorderRadius.circular(5), boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 5)]),
                            child: Center(child: Text('$saved', style: const TextStyle(color: Color(0xFF4A3B20), fontSize: 11, fontWeight: FontWeight.bold))),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Positioned(
                bottom: 12, left: 12, right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(color: const Color(0xFF211A2D), borderRadius: BorderRadius.circular(18)),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Row(children: [
                      IconButton(onPressed: () => setState(() => page = page > 1 ? page - 1 : 1), icon: const Icon(Icons.chevron_left)),
                      Expanded(child: Text('Strona $page', textAlign: TextAlign.center)),
                      IconButton(onPressed: () => setState(() => page++), icon: const Icon(Icons.chevron_right)),
                    ]),
                    Row(children: [
                      const Icon(Icons.vertical_align_center, size: 18, color: muted),
                      const SizedBox(width: 8),
                      const Expanded(child: Text('Automatyczne przewijanie', style: TextStyle(fontSize: 12))),
                      Switch(value: autoScroll, onChanged: (v) => setState(() => autoScroll = v), activeColor: accent),
                    ]),
                  ]),
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}

class Header extends StatelessWidget {
  final String title, subtitle;
  const Header(this.title, this.subtitle, {super.key});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 29, fontWeight: FontWeight.w800, letterSpacing: -.6)),
    const SizedBox(height: 4),
    Text(subtitle, style: const TextStyle(color: muted)),
  ]);
}
class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});
  @override
  Widget build(BuildContext context) => Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700));
}
class BookTile extends StatelessWidget {
  final String title, subtitle;
  final double progress;
  final Color color;
  final IconData icon;
  final VoidCallback? onTap;
  const BookTile({super.key, required this.title, required this.subtitle, required this.progress, required this.color, required this.icon, this.onTap});
  @override
  Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(18), child: Container(
    margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
    child: Row(children: [
      Container(width: 76, height: 104, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: Colors.white70, size: 32)),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
        const SizedBox(height: 5),
        Text(subtitle, style: const TextStyle(color: muted, fontSize: 12)),
        const SizedBox(height: 15),
        ClipRRect(borderRadius: BorderRadius.circular(20), child: LinearProgressIndicator(value: progress, minHeight: 6, backgroundColor: panel2, color: accent)),
        const SizedBox(height: 5),
        Text('\${(progress * 100).round()}%', style: const TextStyle(color: muted, fontSize: 11)),
      ])),
    ]),
  ));
}
class CollectionChip extends StatelessWidget {
  final String label; final IconData icon;
  const CollectionChip(this.label, this.icon, {super.key});
  @override
  Widget build(BuildContext context) => Chip(avatar: Icon(icon, size: 16, color: accent), label: Text(label), backgroundColor: panel, side: BorderSide.none);
}
class CardPanel extends StatelessWidget {
  final Widget child;
  const CardPanel({required this.child, super.key});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)), child: child);
}
class SettingData {
  final IconData icon; final String title, subtitle;
  const SettingData(this.icon, this.title, this.subtitle);
}
class SettingsGroup extends StatelessWidget {
  final String title; final List<SettingData> items;
  const SettingsGroup({required this.title, required this.items, super.key});
  @override
  Widget build(BuildContext context) => CardPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(color: accent, fontWeight: FontWeight.w700)),
    const SizedBox(height: 8),
    for (final item in items) ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(item.icon, color: muted),
      title: Text(item.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      subtitle: Text(item.subtitle, style: const TextStyle(fontSize: 11, color: muted)),
      trailing: const Icon(Icons.chevron_right, color: muted),
      onTap: () => notice(context, item.title),
    ),
  ]));
}
void notice(BuildContext context, String feature) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$feature: funkcja zostanie dodana w kolejnym etapie.')));
}
