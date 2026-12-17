import 'package:flutter/material.dart';
import 'data/ubumwe_data.dart';

void main() {
  runApp(const UbumweApp());
}

class UbumweApp extends StatefulWidget {
  const UbumweApp({super.key});

  @override
  State<UbumweApp> createState() => _UbumweAppState();
}

class _UbumweAppState extends State<UbumweApp> {
  bool _isKirundi = false;
  bool _entered = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UBUMWE BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          primary: const Color(0xFF00695C),
          secondary: const Color(0xFF1565C0),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F8F7),
      ),
      home: !_entered
          ? UbumweWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : UbumweMainShell(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class UbumweWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const UbumweWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF004D40), Color(0xFF00796B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.diversity_3, color: Colors.white, size: 36),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'UBUMWE BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Kahise kacu karatwigisha, ubumwe bwacu bukubaka kazoza. »'
                        : '« Notre histoire nous enseigne, notre unité construit notre avenir. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 14.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Urubuga rw’amahoro, ukwizerana n’ugukorera hamwe mu Burundi.'
                        : 'Plateforme d’éducation à la paix, de réconciliation et de cohésion sociale.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: const Color(0xFFE0F2F1), borderRadius: BorderRadius.circular(10)),
              child: Text(
                rn
                    ? 'ℹ️ Iyi porogaramu ntisaba ubwoko bwawe. Buri muntu afise agaciro kamwe.'
                    : 'ℹ️ Aucune appartenance ethnique n’est demandée. L’application rassemble tous les citoyens sur un pied d’égalité.',
                style: const TextStyle(fontSize: 12.5, color: Color(0xFF004D40), fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Tangura' : 'Commencer',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UbumweMainShell extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onBackHome;

  const UbumweMainShell({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onBackHome,
  });

  @override
  State<UbumweMainShell> createState() => _UbumweMainShellState();
}

class _UbumweMainShellState extends State<UbumweMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      PeaceAcademyScreen(isKirundi: rn),
      HistoryScreen(isKirundi: rn),
      PrejudiceScreen(isKirundi: rn),
      PeaceDialogueScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        title: const Text('UBUMWE BURUNDI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF00695C), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Amahoro' : 'Académie',
          ),
          NavigationDestination(
            icon: const Icon(Icons.history_edu_outlined),
            selectedIcon: const Icon(Icons.history_edu),
            label: rn ? 'Kahise' : 'Histoire',
          ),
          NavigationDestination(
            icon: const Icon(Icons.psychology_outlined),
            selectedIcon: const Icon(Icons.psychology),
            label: rn ? 'Ibitekerezo' : 'Préjugés',
          ),
          NavigationDestination(
            icon: const Icon(Icons.forum_outlined),
            selectedIcon: const Icon(Icons.forum),
            label: rn ? 'Ikiyago' : 'Dialogue',
          ),
        ],
      ),
    );
  }
}

class PeaceAcademyScreen extends StatefulWidget {
  final bool isKirundi;
  const PeaceAcademyScreen({super.key, required this.isKirundi});

  @override
  State<PeaceAcademyScreen> createState() => _PeaceAcademyScreenState();
}

class _PeaceAcademyScreenState extends State<PeaceAcademyScreen> {
  final Set<int> _done = {1};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final progress = _done.length / peaceCoursesList.length;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE0F2F1),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'Ishure ry’amahoro' : 'Académie de la paix', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004D40))),
                const SizedBox(height: 6),
                Text('${(progress * 100).round()} % — ${_done.length} / ${peaceCoursesList.length}'),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: progress, minHeight: 9, borderRadius: BorderRadius.circular(6)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...peaceCoursesList.map((c) {
          final isDone = _done.contains(c.number);
          final pts = rn ? c.pointsRn : c.pointsFr;
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: isDone ? const Color(0xFF00695C) : Colors.grey.shade300,
                child: isDone
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : Text('${c.number}', style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
              title: Text(rn ? c.titleRn : c.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
              subtitle: Text(rn ? c.summaryRn : c.summaryFr, style: const TextStyle(fontSize: 12)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ...pts.map((p) => Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Text('• $p', style: const TextStyle(fontSize: 13.5)),
                          )),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDone ? Colors.grey : const Color(0xFF00695C),
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            if (isDone) {
                              _done.remove(c.number);
                            } else {
                              _done.add(c.number);
                            }
                          });
                        },
                        child: Text(isDone ? (rn ? 'Vyarangiye ✓' : 'Terminé ✓') : (rn ? 'Heza iki cigwa' : 'Marquer comme lu')),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class HistoryScreen extends StatelessWidget {
  final bool isKirundi;
  const HistoryScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: historyChaptersList.length,
      itemBuilder: (context, i) {
        final h = historyChaptersList[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? h.periodRn : h.periodFr, style: const TextStyle(fontSize: 11.5, color: Color(0xFF1565C0), fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(rn ? h.titleRn : h.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
                const SizedBox(height: 8),
                Text(rn ? h.contentRn : h.contentFr, style: const TextStyle(fontSize: 13.5, height: 1.4)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class PrejudiceScreen extends StatelessWidget {
  final bool isKirundi;
  const PrejudiceScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: prejudiceCasesList.length,
      itemBuilder: (context, i) {
        final p = prejudiceCasesList[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? p.statementRn : p.statementFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFFC62828))),
                const SizedBox(height: 8),
                Text(rn ? p.analysisRn : p.analysisFr, style: const TextStyle(fontSize: 13.5)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: const Color(0xFFE0F2F1), borderRadius: BorderRadius.circular(8)),
                  child: Text(rn ? p.responseRn : p.responseFr, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF004D40))),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class PeaceDialogueScreen extends StatefulWidget {
  final bool isKirundi;
  const PeaceDialogueScreen({super.key, required this.isKirundi});

  @override
  State<PeaceDialogueScreen> createState() => _PeaceDialogueScreenState();
}

class _PeaceDialogueScreenState extends State<PeaceDialogueScreen> {
  final Set<String> _supported = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: peaceDialogueTopicsList.length,
      itemBuilder: (context, i) {
        final t = peaceDialogueTopicsList[i];
        final isSup = _supported.contains(t.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? t.titleRn : t.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5, color: Color(0xFF00695C))),
                const SizedBox(height: 6),
                Text(rn ? t.questionRn : t.questionFr, style: const TextStyle(fontSize: 14, height: 1.35)),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    icon: Icon(isSup ? Icons.thumb_up : Icons.thumb_up_outlined, color: const Color(0xFF00695C)),
                    label: Text(
                      isSup
                          ? (rn ? 'Ndavyemeye ✓' : 'Je comprends mieux ✓')
                          : (rn ? 'Ndavyemeye (${t.reactions})' : 'Je comprends mieux (${t.reactions})'),
                    ),
                    onPressed: () {
                      setState(() {
                        if (isSup) {
                          _supported.remove(t.id);
                        } else {
                          _supported.add(t.id);
                        }
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
