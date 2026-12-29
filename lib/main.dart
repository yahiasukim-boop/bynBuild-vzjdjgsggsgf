import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const TodayPioneersApp());

const navy = Color(0xFF10264A);
const gold = Color(0xFFE7B84B);
const cream = Color(0xFFF6F7FB);
const supportPhone = '967734366490';

class Station {
  const Station({required this.id, required this.title, required this.subtitle, required this.icon, required this.color, required this.description, required this.steps});
  final String id, title, subtitle, description;
  final IconData icon;
  final Color color;
  final List<String> steps;
}

const stations = <Station>[
  Station(id: 'welcome', title: 'بوابة الزمن', subtitle: 'أهلاً بكم في رحلتنا', icon: Icons.auto_awesome, color: Color(0xFF5478D5), description: 'مرحباً بكم في مدارس طلائع الغد الأهلية النموذجية. افتتحت المدرسة في العام الدراسي 2015-2016، ومنذ ذلك الحين واصلت مسيرة التميز في الإبداع المدرسي والتحصيل العلمي والأنشطة. تعرض هذه البوابة أبرز المحطات والإنجازات التي زودتنا بها المدرسة.',
    steps: [
      '2015-2016: افتتاح مدارس طلائع الغد الأهلية النموذجية.',
      '2016-2017: المركز الأول على مستوى المديرية والمركز الرابع على مستوى المحافظة في الإبداع المدرسي.',
      'إنجازات التحصيل: أمة الرحمن مخيي وأمل عنتر في المركز السابع على مستوى المحافظة، وياسين منير هندي في المركز العاشر على مستوى المحافظة والأول على مستوى المديرية في الصف التاسع؛ وذُكر تكريمهم بأجهزة حاسوب محمولة.',
      '2022-2023: زين العابدين كريمي في المركز الثالث على مستوى المحافظة والأول على مستوى المديرية، ونهلة حلمي في المركز الأول على مستوى المديرية في الصف التاسع؛ وذُكر تكريمهما بشيكات.',
      '2022-2023: المركز الثالث على مستوى المحافظة في لعبة الشطرنج.',
      '2023-2024: ثلاثة مراكز على مستوى المحافظة في الصف التاسع: شهد عنتر (الثالث)، وشذى عون (الخامس)، ومنيا عنتر (التاسع)؛ وذُكر تكريمهن بعقود ذهب.',
      '2024-2025: أمة الرحمن عنتر في المركز السابع على مستوى الجمهورية، وذُكر تكريمها بسيارة.',
      '2024-2025: عبدالعزيز صادق في المركز العاشر على مستوى المحافظة والأول على مستوى المديرية في الصف التاسع؛ وذُكر تكريمه بحاسوب محمول.',
      '2024-2025: المركز الأول على مستوى المحافظة في المواهب.'
    ]),
  Station(id: 'foundation', title: 'رحلة التأسيس', subtitle: 'من البدايات إلى اليوم', icon: Icons.history_edu, color: Color(0xFF2D9B83), description: 'هنا تبدأ الحكاية. توثّق هذه المحطة مراحل تأسيس المدرسة وتطورها عبر السنوات، من خلال الصور والوثائق المعتمدة التي تضيفها إدارة المدرسة.', steps: ['البداية والتأسيس.', 'محطات التطور والتوسع.', 'المدرسة اليوم ورؤيتها التعليمية.']),
  Station(id: 'achievements', title: 'إنجازاتنا تتحدث', subtitle: 'نجاحات نفخر بها', icon: Icons.emoji_events, color: Color(0xFFE1A52D), description: 'مساحة لعرض الجوائز والمشاركات والمسابقات والتكريمات التي حققتها المدرسة وطلابها. أضيفوا هنا الإنجازات الموثقة وتواريخها.', steps: ['المسابقات والجوائز.', 'التكريمات والشهادات.', 'المبادرات والنجاحات المجتمعية.']),
  Station(id: 'heroes', title: 'أبطال طلائع الغد', subtitle: 'مواهب تصنع المستقبل', icon: Icons.school, color: Color(0xFF8C65C8), description: 'نتعرف في هذه المحطة على قصص الطلاب المتميزين ومشاريعهم وابتكاراتهم، مع نشر الصور والأسماء بعد الحصول على موافقات المدرسة وأولياء الأمور.', steps: ['مشاريع طلابية مبتكرة.', 'قصص تميز وإبداع.', 'مواهب وإنجازات تستحق التقدير.']),
  Station(id: 'today', title: 'مدرستنا اليوم', subtitle: 'بيئة تعلم وإبداع', icon: Icons.apartment, color: Color(0xFF318DBB), description: 'جولة تعريفية بأقسام المدرسة ومرافقها وأنشطتها التعليمية والثقافية والرياضية والتقنية.', steps: ['الفصول والمرافق التعليمية.', 'الأنشطة الثقافية والرياضية.', 'المعامل والابتكار والتقنية.']),
  Station(id: 'future', title: 'رؤية المستقبل', subtitle: 'نحو تعليم يصنع الغد', icon: Icons.rocket_launch, color: Color(0xFFDE7662), description: 'ننظر معاً إلى مستقبل التعليم في طلائع الغد، حيث تلتقي المعرفة بالتقنية والابتكار لصناعة جيل قادر على قيادة المستقبل.', steps: ['تعليم رقمي وتفاعلي.', 'الذكاء الاصطناعي والابتكار.', 'طلاب مبدعون لمستقبل أفضل.']),
];


// النصوص الأصلية التي تحملها رموز QR المرفقة، مرتبة حسب بوابة التطبيق.
const Map<String, String> stationQrContent = {
  'heroes': r'''أبطال طلائع الغد
مدارس طلائع الغد الأهلية النموذجية
محافظة الحديدة – مديرية الجراحي

نفخر بأبطالنا من الطلاب والطالبات، ونعتز بما حققوه من إنجازات علمية وتنافسية وتكريمات، ومن أبرز ما توثقه صور الإنجازات:

• حصول مدارس طلائع الغد الأهلية النموذجية على المركز الأول على مستوى مدارس المديرية في المسابقات العلمية المنهجية، وفق شهادة التكريم المرفقة.
• تميز طلاب وطالبات الصف التاسع وتحقيق مراكز متقدمة في المنافسات على مستوى المديرية.
• تكريم الطالبات المتميزات وحصولهن على دروع وشهادات تقدير.
• تكريم الطالبة آمنة الرحمن عبدالله عنتر لتفوقها في نتيجة الثانوية العامة، وظهور اسمها في شهادة الترتيب السابع على مستوى الجمهورية للعام الدراسي 2023/2024.
• مشاركات طلابية وأنشطة مدرسية تُبرز المواهب والجد والاجتهاد.

هذه الإنجازات ثمرة العمل والمثابرة، ودافع لمزيد من التفوق والنجاح.
أبطال طلائع الغد… إنجازات ترفع الرأس ومستقبل نصنعه معاً.''',
  'today': r'''مدرستنا اليوم
مدارس طلائع الغد الأهلية النموذجية
محافظة الحديدة – مديرية الجراحي

إنجاز جديد نفخر به!
تهنئة خاصة بمناسبة تحقيق طالبات مدارس طلائع الغد الأهلية النموذجية المركز الثالث على مستوى المحافظة.

هذا الإنجاز ثمرة الجهد والاجتهاد، ومصدر فخر لمدرستنا وكادرها وطالباتها المتميزات.
مبارك لهن هذا النجاح المستحق، مع أطيب التمنيات بمزيد من التفوق والنجاح.

مدارس طلائع الغد الأهلية النموذجية
معاً نحو مستقبل مشرق وناجح.''',
  'future': r'''رؤية المستقبل
مدارس طلائع الغد الأهلية النموذجية

نطمح إلى بناء جيلٍ واعٍ ومبدع، يمتلك العلم والقيم والمهارات، ويثق بقدراته ويسهم في خدمة مجتمعه وصناعة مستقبل أفضل.

رؤيتنا:
• تعليم نوعي يواكب التطور ويحفّز التفكير والإبداع.
• بيئة مدرسية آمنة ومحفزة على التعلم والتميز.
• غرس القيم والأخلاق وروح المسؤولية والتعاون.
• اكتشاف مواهب الطلاب والطالبات وتنمية قدراتهم.
• توظيف المعرفة والمهارات لإعداد قادة المستقبل.

رسالتنا:
تقديم تعليم متميز يجمع بين المعرفة والقيم، ويهيئ الطلاب والطالبات لمواصلة التعلم وتحقيق طموحاتهم.

مدارس طلائع الغد الأهلية النموذجية
معاً نحو مستقبل مشرق وناجح.''',
  'achievements': r'''إنجازاتنا تتحدث
مدارس طلائع الغد الأهلية النموذجية

نفخر بإنجازات طلابنا وطالباتنا ومشاركاتهم المتميزة، ومنها:
• تحقيق طالبات المدرسة المركز الثالث على مستوى المحافظة في المسابقة، كما يظهر في شهادة التكريم.
• مشاركات طلابية ورياضية تُوّجت بالتكريم والميداليات والشهادات.
• تكريم الطلاب والطالبات المتميزين في الأنشطة والفعاليات المدرسية.
• أنشطة تربوية وثقافية واحتفالات تبرز مواهب أبنائنا وبناتنا.

كل إنجاز وراءه جهد ومثابرة، وكل نجاح بداية لطموح أكبر.
مدارس طلائع الغد الأهلية النموذجية
معاً نحو مستقبل مشرق وناجح.''',
  'foundation': r'''رحلة التأسيس

حصول طالبات الصف التاسع (بنات) على المركز الثالث على مستوى المحافظة، والمركز الأول على مستوى المديرية.

كما حصل طلاب الصف الثالث الثانوي على المركز الثاني على مستوى المحافظة، والمركز الأول على مستوى المديرية، في المسابقات المنهجية.''',
  'welcome': r'''حصول طالبات الصف التاسع على المركز الثالث على مستوى المحافظة، والمركز الأول على مستوى المديرية.

كما حصل طلاب الصف الثالث الثانوي على المركز الثاني على مستوى المحافظة، والمركز الأول على مستوى المديرية، وذلك في المسابقات المنهجية.

ألف مبارك للطلاب والطالبات، وللهيئة التعليمية والإدارية، مع أطيب الأمنيات بمزيد من التفوق والنجاح.''',
};

const Map<String, String> stationQrAssets = {
  'heroes': 'assets/qr_heroes.png',
  'today': 'assets/qr_today.png',
  'future': 'assets/qr_future.png',
  'achievements': 'assets/qr_achievements.png',
  'foundation': 'assets/qr_foundation.png',
  'welcome': 'assets/qr_welcome.png',
};

class TodayPioneersApp extends StatefulWidget {
  const TodayPioneersApp({super.key});
  @override
  State<TodayPioneersApp> createState() => _TodayPioneersAppState();
}

class _TodayPioneersAppState extends State<TodayPioneersApp> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    final lightScheme = ColorScheme.fromSeed(seedColor: navy, brightness: Brightness.light);
    final darkScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF9BBEFF), brightness: Brightness.dark);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'طلائع الغد عبر الزمن',
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(useMaterial3: true, colorScheme: lightScheme, scaffoldBackgroundColor: Colors.transparent, appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0), navigationBarTheme: NavigationBarThemeData(backgroundColor: cream.withValues(alpha: .94))),
      darkTheme: ThemeData(useMaterial3: true, colorScheme: darkScheme, scaffoldBackgroundColor: Colors.transparent, appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0), navigationBarTheme: NavigationBarThemeData(backgroundColor: const Color(0xFF111827).withValues(alpha: .96))),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: isDark ? const Color(0xFF0B1220) : cream),
            Center(child: Opacity(opacity: isDark ? .055 : .075, child: Image.asset('assets/school_logo.png', width: 340, fit: BoxFit.contain))),
            if (!isDark) ColoredBox(color: Colors.white.withValues(alpha: .50)),
            child ?? const SizedBox.shrink(),
          ],
        ),
      ),
      home: HomePage(isDark: isDark, onThemeChanged: (value) => setState(() => isDark = value)),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.isDark, required this.onThemeChanged});
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const JourneyPage(),
      const QrGalleryPage(),
      const AboutPage(),
      SettingsPage(isDark: widget.isDark, onThemeChanged: widget.onThemeChanged),
    ];
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'الرحلة'),
          NavigationDestination(icon: Icon(Icons.qr_code_2), label: 'رموز المحطات'),
          NavigationDestination(icon: Icon(Icons.info_outline), label: 'عن المشروع'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'الإعدادات'),
        ],
      ),
    );
  }
}

class JourneyPage extends StatelessWidget {
  const JourneyPage({super.key});
  @override
  Widget build(BuildContext context) => CustomScrollView(slivers: [
    SliverToBoxAdapter(child: Container(
      padding: const EdgeInsets.fromLTRB(22, 24, 22, 28),
      decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF173968), navy]), borderRadius: BorderRadius.vertical(bottom: Radius.circular(30))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [ClipRRect(borderRadius: BorderRadius.circular(14), child: Image.asset('assets/school_logo.png', width: 50, height: 50, fit: BoxFit.cover)), const SizedBox(width: 12), const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('TODAY PIONEERS', style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 2, fontWeight: FontWeight.bold)), Text('مدارس طلائع الغد', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18))]))]),
        const SizedBox(height: 26), const Text('طلائع الغد\nعبر الزمن', style: TextStyle(color: Colors.white, fontSize: 34, height: 1.3, fontWeight: FontWeight.w900)),
        const SizedBox(height: 9), const Text('رحلة تفاعلية في تاريخ المدرسة وإنجازاتها ورؤيتها للمستقبل', style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.7)),
        const SizedBox(height: 20), Row(children: [Expanded(child: FilledButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ScannerPage())), icon: const Icon(Icons.qr_code_scanner), label: const Text('ابدأ تجربة المسح'), style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy, padding: const EdgeInsets.symmetric(vertical: 14)))), const SizedBox(width: 10), OutlinedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const QrGalleryPage())), style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white54), padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14)), child: const Icon(Icons.qr_code_2))])
      ]),
    )),
    SliverPadding(padding: const EdgeInsets.fromLTRB(18, 22, 18, 8), sliver: SliverToBoxAdapter(child: Row(children: [const Expanded(child: Text('محطات الرحلة', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900))), Text('٦ محطات تفاعلية', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 12))]))),
    SliverPadding(padding: const EdgeInsets.fromLTRB(16, 4, 16, 28), sliver: SliverList(delegate: SliverChildBuilderDelegate((context, i) => StationTile(station: stations[i], index: i), childCount: stations.length))),
  ]);
}

class StationTile extends StatelessWidget {
  const StationTile({super.key, required this.station, required this.index});
  final Station station; final int index;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(color: scheme.surface.withValues(alpha: .94), elevation: 0, margin: const EdgeInsets.only(bottom: 11), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19), side: BorderSide(color: scheme.outlineVariant.withValues(alpha: .35))), child: InkWell(borderRadius: BorderRadius.circular(19), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => StationPage(station: station))), child: Padding(padding: const EdgeInsets.all(14), child: Row(children: [Container(width: 54, height: 54, decoration: BoxDecoration(color: station.color.withValues(alpha: .12), borderRadius: BorderRadius.circular(16)), child: Icon(station.icon, color: station.color, size: 28)), const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('المحطة ${index + 1}', style: TextStyle(color: station.color, fontSize: 11, fontWeight: FontWeight.bold)), const SizedBox(height: 3), Text(station.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: scheme.onSurface)), Text(station.subtitle, style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant))])), Icon(Icons.chevron_left, color: scheme.onSurfaceVariant)]))));
  }
}

class StationPage extends StatelessWidget {
  const StationPage({super.key, required this.station, this.scannedContent}); final Station station; final String? scannedContent;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(backgroundColor: Colors.transparent, appBar: AppBar(title: Text(station.title)), body: ListView(padding: const EdgeInsets.all(20), children: [Container(height: 150, decoration: BoxDecoration(gradient: LinearGradient(colors: [station.color, station.color.withValues(alpha: .72)]), borderRadius: BorderRadius.circular(25)), child: Icon(station.icon, color: Colors.white, size: 76)), const SizedBox(height: 22), Text(station.subtitle, style: TextStyle(color: station.color, fontWeight: FontWeight.bold)), const SizedBox(height: 8), Text(station.title, style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900, color: scheme.onSurface)), const SizedBox(height: 12), Text(station.description, style: TextStyle(fontSize: 16, height: 1.9, color: scheme.onSurface)), const SizedBox(height: 20), Text('محتوى المحطة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: scheme.onSurface)), const SizedBox(height: 8), ...station.steps.map((s) => ListTile(contentPadding: EdgeInsets.zero, leading: Icon(Icons.check_circle, color: station.color), title: Text(s))), if (scannedContent != null) ...[const SizedBox(height: 14), Card(color: scheme.surfaceContainerHighest, child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('البيانات الواردة من الباركود', style: TextStyle(fontWeight: FontWeight.bold, color: station.color, fontSize: 17)), const SizedBox(height: 10), SelectableText(scannedContent!, style: TextStyle(height: 1.9, color: scheme.onSurface))])))], const SizedBox(height: 12), FilledButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ScannerPage(expectedId: station.id))), icon: const Icon(Icons.qr_code_scanner), label: const Text('امسح علامة هذه المحطة'))]));
  }
}

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key, this.expectedId});
  final String? expectedId;
  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController cameraController = MobileScannerController();
  final ImagePicker imagePicker = ImagePicker();
  bool handled = false;
  bool torchOn = false;
  bool pickingImage = false;
  String? error;

  void detected(BarcodeCapture capture) {
    if (handled || capture.barcodes.isEmpty) return;
    final raw = capture.barcodes.first.rawValue;
    if (raw == null) return;
    openQrValue(raw);
  }

  void openQrValue(String raw) {
    String? id;
    if (raw.startsWith('TP_TIME:')) {
      id = raw.substring(8).trim();
    } else {
      final firstLine = raw.trim().split(RegExp(r'\r?\n')).first.trim();
      const titleToId = <String, String>{
        'أبطال طلائع الغد': 'heroes',
        'مدرستنا اليوم': 'today',
        'رؤية المستقبل': 'future',
        'إنجازاتنا تتحدث': 'achievements',
        'رحلة التأسيس': 'foundation',
      };
      id = titleToId[firstLine];
      // رمز المسابقات المنهجية المرفق يحمل نصاً يبدأ مباشرة بالإنجاز.
      if (id == null && raw.contains('طالبات الصف التاسع') && raw.contains('الثالث الثانوي')) {
        id = widget.expectedId ?? 'welcome';
      }
      // إذا كان الرمز لا يبدأ بعنوان، اربطه بالبوابة المطلوبة فقط عند تطابق محتواه.
      if (id == null && widget.expectedId != null && stationQrContent[widget.expectedId!] == raw) {
        id = widget.expectedId;
      }
    }
    Station? foundStation;
    for (final item in stations) {
      if (item.id == id && (widget.expectedId == null || widget.expectedId == item.id)) {
        foundStation = item;
        break;
      }
    }
    if (foundStation == null) {
      if (mounted) setState(() => error = 'لم نتعرّف على هذا الباركود أو أنه لا يخص هذه البوابة. افتح ماسح الباركود من قسمه الصحيح.');
      return;
    }
    final Station selectedStation = foundStation;
    if (!mounted) return;
    setState(() { handled = true; error = null; });
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => StationPage(station: selectedStation, scannedContent: raw.startsWith('TP_TIME:') ? stationQrContent[selectedStation.id] : raw)));
  }

  Future<void> chooseFromGallery() async {
    if (pickingImage || handled) return;
    setState(() { pickingImage = true; error = null; });
    try {
      final XFile? image = await imagePicker.pickImage(source: ImageSource.gallery);
      if (image == null || !mounted) return;
      final BarcodeCapture? capture = await cameraController.analyzeImage(image.path);
      if (!mounted) return;
      if (capture == null || capture.barcodes.isEmpty) {
        setState(() => error = 'لم يتم العثور على باركود واضح في الصورة. جرّب صورة أوضح.');
      } else {
        detected(capture);
      }
    } catch (_) {
      if (mounted) setState(() => error = 'تعذّر قراءة الصورة. تأكد من اختيار صورة تحتوي على QR.');
    } finally {
      if (mounted) setState(() => pickingImage = false);
    }
  }

  Future<void> toggleFlash() async {
    try {
      await cameraController.toggleTorch();
      if (mounted) setState(() => torchOn = !torchOn);
    } catch (_) {
      if (mounted) setState(() => error = 'الفلاش غير متاح على هذا الجهاز.');
    }
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.black,
    appBar: AppBar(title: const Text('ماسح الواقع المعزز'), backgroundColor: Colors.black, foregroundColor: Colors.white),
    body: Stack(children: [
      MobileScanner(controller: cameraController, onDetect: detected,
        errorBuilder: (context, exception) => Center(child: Padding(padding: const EdgeInsets.all(24), child: Text('تعذّر تشغيل الكاميرا. تحقق من إذن الكاميرا ثم أعد المحاولة.\n${exception.errorCode.name}', textAlign: TextAlign.center, style: const TextStyle(color: Colors.white)))),
      ),
      Align(alignment: Alignment.center, child: IgnorePointer(child: Container(width: 250, height: 250, decoration: BoxDecoration(border: Border.all(color: gold, width: 4), borderRadius: BorderRadius.circular(24))))),
      Positioned(top: 18, right: 18, child: Material(color: navy.withValues(alpha: .92), borderRadius: BorderRadius.circular(16), child: IconButton(
        tooltip: torchOn ? 'إيقاف الفلاش' : 'تشغيل الفلاش', onPressed: toggleFlash,
        icon: Icon(torchOn ? Icons.flash_on : Icons.flash_off, color: torchOn ? gold : Colors.white, size: 28),
      ))),
      Positioned(bottom: 28, left: 18, right: 18, child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: navy.withValues(alpha: .95), borderRadius: BorderRadius.circular(18)), child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('وجّه الكاميرا نحو رمز المحطة', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 5), const Text('أو اختر صورة الباركود من معرض الصور', style: TextStyle(color: Colors.white70, fontSize: 12)),
        if (error != null) Padding(padding: const EdgeInsets.only(top: 8), child: Text(error!, textAlign: TextAlign.center, style: const TextStyle(color: Colors.amber))),
        const SizedBox(height: 12),
        SizedBox(width: double.infinity, child: FilledButton.icon(
          onPressed: pickingImage ? null : chooseFromGallery,
          icon: pickingImage ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.photo_library_outlined),
          label: Text(pickingImage ? 'جارٍ فحص الصورة...' : 'اختيار الباركود من المعرض'),
          style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy, padding: const EdgeInsets.symmetric(vertical: 13)),
        )),
      ]))),
    ]),
  );
}

class QrGalleryPage extends StatelessWidget {
  const QrGalleryPage({super.key});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(backgroundColor: Colors.transparent, appBar: AppBar(title: const Text('رموز محطات الرحلة')), body: ListView(padding: const EdgeInsets.all(16), children: [
      Text('هذه هي الباركودات الأصلية الخاصة بكل بوابة. عند مسح الرمز بكاميرا التطبيق أو اختياره من المعرض، تُفتح البوابة المناسبة وتظهر البيانات الموجودة داخل الرمز.', style: TextStyle(height: 1.8, color: scheme.onSurface)),
      const SizedBox(height: 12),
      ...stations.map((station) => Card(color: scheme.surface.withValues(alpha: .96), elevation: 0, margin: const EdgeInsets.only(bottom: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)), child: Padding(padding: const EdgeInsets.all(15), child: Row(children: [
        Image.asset(stationQrAssets[station.id]!, width: 104, height: 104, fit: BoxFit.contain, errorBuilder: (_, __, ___) => QrImageView(data: 'TP_TIME:${station.id}', size: 104, backgroundColor: Colors.white)),
        const SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(station.id == 'welcome' ? 'مدرسة طلائع الغد – بوابة الزمن' : station.title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, color: scheme.onSurface)),
          const SizedBox(height: 5), Text(station.subtitle, style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12)),
          const SizedBox(height: 8), const Text('امسح الرمز لفتح المحطة', style: TextStyle(fontSize: 11)),
        ])),
      ])))),
    ]));
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(backgroundColor: Colors.transparent, appBar: AppBar(title: const Text('عن المشروع')), body: ListView(padding: const EdgeInsets.all(22), children: [
      Center(child: ClipRRect(borderRadius: BorderRadius.circular(24), child: Image.asset('assets/school_logo.png', width: 150, height: 150, fit: BoxFit.cover))),
      const SizedBox(height: 20),
      Text('عن المشروع', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900, color: scheme.onSurface)),
      const SizedBox(height: 10),
      Text('طلائع الغد عبر الزمن – الواقع المعزز لمسيرة المدرسة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17, height: 1.6, color: scheme.onSurface)),
      const SizedBox(height: 10),
      Text('مشروع تقني إبداعي يوظف الهاتف الذكي لعرض محتوى رقمي تفاعلي مرتبط بعلامات QR، بهدف توثيق تاريخ المدرسة وإنجازاتها وتعريف الزوار برؤيتها المستقبلية.', style: TextStyle(height: 1.9, color: scheme.onSurface)),
      const SizedBox(height: 20),
      Text('مدارس طلائع الغد الأهلية النموذجية', style: TextStyle(fontWeight: FontWeight.bold, color: scheme.onSurface)),
      Text('مهرجان طلائع الغد الثقافي العلمي والإبداعي – 1 يناير 2027م', style: TextStyle(height: 1.8, color: scheme.onSurface)),
      const SizedBox(height: 20),
      Card(color: scheme.surface.withValues(alpha: .95), child: const ListTile(leading: Icon(Icons.code), title: Text('مطور البرنامج'), subtitle: Text('يحي حميد سقيم'))),
      Text('فريق الدعم الفني', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: scheme.onSurface)),
      const SizedBox(height: 8),
      const ContactButtons(),
      const SizedBox(height: 16),
      Text('تنبيه: المحتوى التاريخي والصور والجوائز تحتاج إلى اعتماد إدارة المدرسة قبل النشر. لا تنشروا صور الطلاب أو بياناتهم إلا بعد الحصول على الموافقات اللازمة.', style: TextStyle(height: 1.8, color: scheme.onSurfaceVariant)),
    ]));
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.isDark, required this.onThemeChanged});
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(backgroundColor: Colors.transparent, appBar: AppBar(title: const Text('الإعدادات')), body: ListView(padding: const EdgeInsets.all(20), children: [
      Card(color: scheme.surface.withValues(alpha: .95), child: SwitchListTile(
        secondary: Icon(isDark ? Icons.dark_mode : Icons.light_mode, color: gold),
        title: const Text('الوضع الداكن'),
        subtitle: Text(isDark ? 'المظهر الداكن مفعّل' : 'المظهر الفاتح مفعّل'),
        value: isDark,
        onChanged: onThemeChanged,
      )),
      const SizedBox(height: 14),
      Card(color: scheme.surface.withValues(alpha: .95), child: const ListTile(leading: Icon(Icons.person_outline), title: Text('مطور البرنامج'), subtitle: Text('يحي حميد سقيم'))),
      const SizedBox(height: 12),
      Text('فريق الدعم الفني', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19, color: scheme.onSurface)),
      const SizedBox(height: 8),
      const ContactButtons(),
      const SizedBox(height: 18),
      Center(child: Text('طلائع الغد عبر الزمن • الإصدار 1.0', style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12))),
    ]));
  }
}

class ContactButtons extends StatelessWidget {
  const ContactButtons({super.key});

  Future<void> _open(BuildContext context, Uri uri) async {
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تعذّر فتح تطبيق التواصل. تحقق من تثبيته أو اتصال الإنترنت.')));
    }
  }

  Future<void> _openTelegram(BuildContext context) async {
    final appUri = Uri.parse('tg://resolve?phone=$supportPhone');
    var ok = await launchUrl(appUri, mode: LaunchMode.externalApplication);
    if (!ok) {
      ok = await launchUrl(Uri.parse('https://t.me/+$supportPhone'), mode: LaunchMode.externalApplication);
    }
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تعذّر فتح تيليجرام. تحقق من تثبيته أو إعدادات الخصوصية.')));
    }
  }

  @override
  Widget build(BuildContext context) => Column(children: [
    SizedBox(width: double.infinity, child: FilledButton.icon(
      onPressed: () => _open(context, Uri.parse('https://wa.me/$supportPhone')),
      icon: const Icon(Icons.chat),
      label: const Text('التواصل عبر واتساب'),
      style: FilledButton.styleFrom(backgroundColor: const Color(0xFF168C52), foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
    )),
    const SizedBox(height: 9),
    SizedBox(width: double.infinity, child: OutlinedButton.icon(
      onPressed: () => _openTelegram(context),
      icon: const Icon(Icons.send),
      label: const Text('التواصل عبر تيليجرام'),
      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
    )),
  ]);
}
