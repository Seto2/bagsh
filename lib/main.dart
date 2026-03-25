import 'package:flutter/material.dart';

void main() => runApp(const BagshApp());

class BagshApp extends StatelessWidget {
  const BagshApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF0D5C63);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bagsh',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F4EC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          primary: seed,
          secondary: const Color(0xFFF4A259),
          surface: Colors.white,
        ),
      ),
      home: const TeacherHome(),
    );
  }
}

class TeacherHome extends StatefulWidget {
  const TeacherHome({super.key});

  @override
  State<TeacherHome> createState() => _TeacherHomeState();
}

class _TeacherHomeState extends State<TeacherHome> {
  int nav = 0;
  int dashboardState = 0;
  bool registered = false;
  String slotType = 'Онол';
  final attendance = [true, true, false, true, false];
  final requests = <Map<String, String>>[
    {'name': 'Номин', 'time': 'Өнөөдөр 11:00'},
    {'name': 'Тэмүүжин', 'time': 'Маргааш 09:30'},
    {'name': 'Анударь', 'time': 'Баасан 16:00'},
  ];
  final slots = <Map<String, String>>[
    {'day': 'Даваа', 'time': '09:00 - 10:00', 'type': 'Онол'},
    {'day': 'Лхагва', 'time': '14:00 - 15:30', 'type': 'Дадлага'},
    {'day': 'Баасан', 'time': '18:00 - 19:00', 'type': 'Онол'},
  ];

  void openAddSlot() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          decoration: const BoxDecoration(
            color: Color(0xFFF7F4EC),
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Цаг нэмэх',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 16),
              buildInput('Өдөр', 'Жишээ: Бямба'),
              const SizedBox(height: 12),
              buildInput('Цаг', '13:00 - 14:30'),
              const SizedBox(height: 12),
              const Text('Төрөл', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('Онол'),
                      selected: slotType == 'Онол',
                      onSelected: (_) => setModalState(() => slotType = 'Онол'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('Дадлага'),
                      selected: slotType == 'Дадлага',
                      onSelected: (_) =>
                          setModalState(() => slotType = 'Дадлага'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              buildActionButton(
                label: 'Хадгалах',
                icon: Icons.save_rounded,
                onPressed: () {
                  setState(() {
                    slots.add({
                      'day': 'Ням',
                      'time': '12:30 - 13:30',
                      'type': slotType,
                    });
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInput(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildActionButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
    Color? color,
  }) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
      ),
    );
  }

  Widget box({required Widget child, EdgeInsets padding = const EdgeInsets.all(18)}) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      registerPage(),
      dashboardPage(),
      schedulePage(),
      requestPage(),
      attendancePage(),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(key: ValueKey(nav), child: pages[nav]),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: nav,
        onDestinationSelected: (value) => setState(() => nav = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.app_registration_outlined), label: 'Бүртгэл'),
          NavigationDestination(icon: Icon(Icons.space_dashboard_outlined), label: 'Хяналт'),
          NavigationDestination(icon: Icon(Icons.calendar_month_outlined), label: 'Хуваарь'),
          NavigationDestination(icon: Icon(Icons.inbox_outlined), label: 'Хүсэлт'),
          NavigationDestination(icon: Icon(Icons.fact_check_outlined), label: 'Ирц'),
        ],
      ),
    );
  }

  Widget registerPage() {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          const Text('Багшийн апп', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          const Text('Docx дээрх register screen-ийг Flutter app дээр орууллаа.'),
          const SizedBox(height: 20),
          box(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Бүртгэл', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 16),
                buildInput('Овог нэр', 'Жишээ: Бат-Эрдэнэ'),
                const SizedBox(height: 12),
                buildInput('Утасны дугаар', '9911 2233'),
                const SizedBox(height: 12),
                buildInput('Имэйл', 'bagsh@example.com'),
                const SizedBox(height: 16),
                const Text('Ангилал', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: ['B ангилал', 'C ангилал', 'Онолын багш']
                      .map((item) => Chip(label: Text(item), backgroundColor: const Color(0xFFE1F1EE)))
                      .toList(),
                ),
                const SizedBox(height: 16),
                const Text('Хичээлийн төрөл', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                ...['Онолын хичээл', 'Дадлагын хичээл'].map(
                  (item) => Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F4EC),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(children: [
                      const Checkbox(value: true, onChanged: null),
                      Text(item),
                    ]),
                  ),
                ),
                const SizedBox(height: 12),
                buildActionButton(
                  label: registered ? 'Амжилттай бүртгэгдсэн' : 'Бүртгүүлэх',
                  icon: registered ? Icons.check_circle_rounded : Icons.arrow_forward_rounded,
                  onPressed: () => setState(() => registered = !registered),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget dashboardPage() {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Хяналтын самбар', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
                    SizedBox(height: 6),
                    Text('Today card, status card, quick actions, loading/empty/error state.'),
                  ],
                ),
              ),
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 0, label: Text('Идэвхтэй')),
                  ButtonSegment(value: 1, label: Text('Хоосон')),
                  ButtonSegment(value: 2, label: Text('Алдаа')),
                ],
                selected: {dashboardState},
                onSelectionChanged: (value) => setState(() => dashboardState = value.first),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (dashboardState == 0) ...[
            Container(
              height: 120,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: const LinearGradient(
                  colors: [Color(0xFF0D5C63), Color(0xFF147A7E)],
                ),
              ),
              child: Row(children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Өнөөдрийн эхний хичээл', style: TextStyle(color: Color(0xFFDFF4F2))),
                      SizedBox(height: 6),
                      Text('B ангилал', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800)),
                      SizedBox(height: 6),
                      Text('09:00 - 10:30', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                OutlinedButton(onPressed: () {}, child: const Text('Нээх')),
              ]),
            ),
            const SizedBox(height: 14),
            box(
              child: const Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Төлөв', style: TextStyle(fontWeight: FontWeight.w700)),
                    SizedBox(height: 10),
                    Text('00:18:42', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Color(0xFFF4A259))),
                    SizedBox(height: 6),
                    Text('Одоогоор идэвхтэй 3 сурагч хүлээж байна.'),
                  ]),
                ),
                CircleAvatar(backgroundColor: Color(0xFFE8F4F2), child: Icon(Icons.timer_rounded, color: Color(0xFF0D5C63))),
              ]),
            ),
            const SizedBox(height: 18),
            const Text('Түр үйлдлүүд', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(child: hoverCard(Icons.add_alarm_rounded, 'Slot нэмэх', 'Шинэ цаг бүртгэх')),
              const SizedBox(width: 12),
              Expanded(child: hoverCard(Icons.people_alt_rounded, 'Хүсэлтүүд', 'Шинэ сурагч шалгах')),
            ]),
          ] else if (dashboardState == 1) ...[
            emptyCard('Мэдээлэл алга', 'Өнөөдрийн хичээл эсвэл хүсэлт алга байна.', Icons.inbox_rounded),
          ] else ...[
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1EC),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.error_outline_rounded, color: Color(0xFFD9534F)),
                const SizedBox(height: 12),
                const Text('Алдаа гарлаа', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text('Retry товчоор дахин оролдоно уу.'),
                const SizedBox(height: 14),
                OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.refresh_rounded), label: const Text('Дахин оролдох')),
              ]),
            ),
          ],
        ],
      ),
    );
  }

  Widget schedulePage() {
    return SafeArea(
      child: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            children: [
              Row(children: [
                const Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Хуваарь', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
                    SizedBox(height: 6),
                    Text('Цагийн карт, нэмэх товч, үйлдлийн icon-уудтай хуваарийн дэлгэц.'),
                  ]),
                ),
                FilledButton.icon(onPressed: openAddSlot, icon: const Icon(Icons.add), label: const Text('Нэмэх')),
              ]),
              const SizedBox(height: 18),
              ...slots.map((slot) => Container(
                    height: 94,
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                    child: Row(children: [
                      Container(
                        width: 60,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F4F2),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          slot['day']!.substring(0, 2).toUpperCase(),
                          style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF0D5C63)),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(slot['day']!, style: const TextStyle(fontWeight: FontWeight.w800)),
                            const SizedBox(height: 4),
                            Text('${slot['time']}  •  ${slot['type']}'),
                          ],
                        ),
                      ),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.edit_calendar_rounded)),
                      IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz_rounded)),
                    ]),
                  )),
            ],
          ),
          Positioned(
            right: 20,
            bottom: 20,
            child: FloatingActionButton.extended(
              onPressed: openAddSlot,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Цаг'),
            ),
          ),
        ],
      ),
    );
  }

  Widget requestPage() {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          const Text('Хүсэлт', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          const Text('Сурагчийн карт бүр дээр зөвшөөрөх, татгалзах товчтой болголоо.'),
          const SizedBox(height: 18),
          if (requests.isEmpty)
            emptyCard('Хүсэлт алга', 'Одоогоор хүлээж буй шинэ хүсэлт байхгүй байна.', Icons.mark_email_read_rounded)
          else
            ...requests.asMap().entries.map((entry) => Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(entry.value['name']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Text(entry.value['time']!),
                    const SizedBox(height: 14),
                    Row(children: [
                      Expanded(
                        child: buildActionButton(
                          label: 'Зөвшөөрөх',
                          icon: Icons.check_rounded,
                          color: const Color(0xFF2A9D67),
                          onPressed: () => setState(() => requests.removeAt(entry.key)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: buildActionButton(
                          label: 'Татгалзах',
                          icon: Icons.close_rounded,
                          color: const Color(0xFFD9534F),
                          onPressed: () => setState(() => requests.removeAt(entry.key)),
                        ),
                      ),
                    ]),
                  ]),
                )),
        ],
      ),
    );
  }

  Widget attendancePage() {
    const names = ['Номин', 'Төгөлдөр', 'Анударь', 'Эрхэс', 'Сувд'];
    return SafeArea(
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(20, 16, 20, 18),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Ирц', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
              SizedBox(height: 6),
              Text('Name + checkbox row list, footer save button гэсэн spec-ийг дагасан.'),
            ]),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemBuilder: (context, index) => box(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                child: Row(children: [
                  Expanded(child: Text(names[index], style: const TextStyle(fontWeight: FontWeight.w700))),
                  Checkbox(
                    value: attendance[index],
                    onChanged: (value) => setState(() => attendance[index] = value ?? false),
                  ),
                ]),
              ),
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemCount: names.length,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: buildActionButton(
              label: 'Ирц хадгалах',
              icon: Icons.save_rounded,
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  Widget emptyCard(String title, String description, IconData icon) {
    return box(
      child: Column(children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F4EC),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(children: const [
            _SkeletonBar(widthFactor: 0.75),
            SizedBox(height: 10),
            _SkeletonBar(widthFactor: 1),
            SizedBox(height: 10),
            _SkeletonBar(widthFactor: 0.55),
          ]),
        ),
        const SizedBox(height: 16),
        CircleAvatar(radius: 28, backgroundColor: const Color(0xFFE8F4F2), child: Icon(icon, color: const Color(0xFF0D5C63))),
        const SizedBox(height: 12),
        Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Text(description, textAlign: TextAlign.center),
      ]),
    );
  }

  static Widget hoverCard(IconData icon, String title, String subtitle) {
    return _HoverCard(icon: icon, title: title, subtitle: subtitle);
  }
}

class _HoverCard extends StatefulWidget {
  const _HoverCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  State<_HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<_HoverCard> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: hovered ? const Color(0xFF14323B) : Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: hovered ? Colors.white12 : const Color(0xFFE8F4F2),
              child: Icon(widget.icon, color: hovered ? Colors.white : const Color(0xFF0D5C63)),
            ),
            const SizedBox(height: 16),
            Text(widget.title, style: TextStyle(fontWeight: FontWeight.w800, color: hovered ? Colors.white : null)),
            const SizedBox(height: 6),
            Text(widget.subtitle, style: TextStyle(color: hovered ? const Color(0xFFD3E3E6) : null)),
          ],
        ),
      ),
    );
  }
}

class _SkeletonBar extends StatelessWidget {
  const _SkeletonBar({required this.widthFactor});

  final double widthFactor;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: 14,
        decoration: BoxDecoration(
          color: const Color(0xFFE9E3D7),
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}
