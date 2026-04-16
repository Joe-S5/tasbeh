import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'dart:math';

// 🔹 صوت
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const TasbeehApp());
}

// ================== APP ==================
class TasbeehApp extends StatefulWidget {
  const TasbeehApp({super.key});

  @override
  State<TasbeehApp> createState() => _TasbeehAppState();
}

class _TasbeehAppState extends State<TasbeehApp> {
  bool isDark = false;

  void toggleTheme() {
    setState(() => isDark = !isDark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.lightBlue,
        scaffoldBackgroundColor: const Color(0xFFEAF6FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.lightBlue,
          brightness: Brightness.light,
        ),
      ),

      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D1B2A),
        colorScheme: const ColorScheme.dark(
          primary: Colors.lightBlueAccent,
        ),
      ),

      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: MainScreen(onToggleTheme: toggleTheme),
    );
  }
}

// ================== MAIN ==================
class MainScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const MainScreen({super.key, required this.onToggleTheme});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  final screens = const [
    TasbeehScreen(),
    AzkarScreen(),
    NamesScreen(),
    QiblaScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("📿 Tasbeeh App Just For Asmaa Totty"),
        actions: [
          IconButton(
            icon: const Icon(Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          )
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/bg.jpg", // 👈 حط هنا صورتك
              fit: BoxFit.contain,
              alignment: Alignment.center,
            ),
          ),
          Container(
            color: Colors.black.withOpacity(0.2),
          ),
          screens[currentIndex],
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.blueGrey.shade700,
        backgroundColor: const Color(0xFF0D1B2A),
        type: BottomNavigationBarType.fixed,
        onTap: (i) => setState(() => currentIndex = i),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.fingerprint),
            label: "سبحة",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "أذكار",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.star),
            label: "أسماء",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: "القبلة",
          ),
        ],
      ),
    );
  }
}

// ================== TASBEEH ==================
class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int counter = 0;
  String selected = "سبحان الله";

  // 🔹 صوت
  final player = AudioPlayer();
  bool isPlaying = false;

  void increment() {
  HapticFeedback.lightImpact();

  setState(() {
    counter++;
    if (counter >= 33) counter = 0;
  });

  // 🔹 تشغيل الصوت بدون ما يمنع العداد
  if (!isPlaying) {
    isPlaying = true;

    String soundPath = "";
    if (selected == "سبحان الله") {
      soundPath = "sounds/subhan.m4a";
    } else if (selected == "الحمد لله") {
      soundPath = "sounds/hamd.m4a";
    } else if (selected == "الله أكبر") {
      soundPath = "sounds/allahuakbar.m4a";
    }

    player.play(AssetSource(soundPath)).then((_) {
      isPlaying = false; // بعد ما الصوت يخلص
    });
  }
}

  void reset() {
    setState(() => counter = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DropdownButton<String>(
            value: selected,
            items: ["سبحان الله", "الحمد لله", "الله أكبر"]
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: (v) => setState(() {
              selected = v!;
              counter = 0;
            }),
          ),

          const SizedBox(height: 40),

          GestureDetector(
            onTap: increment,
            child: Container(
              width: 180,
              height: 180,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    Colors.lightBlue,
                    Colors.lightBlueAccent,
                  ],
                ),
              ),
              child: Center(
                child: Text(
                  "$counter",
                  style: const TextStyle(
                    fontSize: 50,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: reset,
            child: const Text("Reset"),
          )
        ],
      ),
    );
  }
}

// باقي الكود: أذكار، أسماء الله، القبلة زي ما هو من غير أي تعديل
// ================== أذكار ==================
class AzkarScreen extends StatelessWidget {
  const AzkarScreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    final azkar = {
      "صباح": [
        "اللهم بك أصبحنا وبك أمسينا وبك نحيا وبك نموت وإليك النشور",
        "أصبحنا على فطرة الإسلام وعلى كلمة الإخلاص وعلى دين نبينا محمد صلى الله عليه وسلم",
        "سبحان الله وبحمده سبحان الله العظيم",
        "اللهم إني أسألك خير هذا اليوم فتحه ونصره ونوره وبركته وهداه"
        "اللهم إني أعوذ بك من شر ما في هذا اليوم وشر ما بعده"
        "اللهم إني أعوذ بك من الكسل وسوء الكبر وأعوذ بك من عذاب في النار وعذاب في القبر"
        "للّهُ لاَ إِلَـهَ إِلاَّ هُوَ الْحَيُّ الْقَيُّومُ لاَ تَأْخُذُهُ سِنَةٌ وَلاَ نَوْمٌ لَّهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الأَرْضِ مَن ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلاَّ بِإِذْنِهِ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ وَلاَ يُحِيطُونَ بِشَيْءٍ مِّنْ عِلْمِهِ إِلاَّ بِمَا شَاء وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالأَرْضَ وَلاَ يَؤُودُهُ حِفْظُهُمَا وَهُوَ الْعَلِيُّ الْعَظِيمُ."
        "اللهم إني أعوذ بك من الكفر والفقر وأعوذ بك من عذاب القبر لا إله إلا أنت"
        "اللهم إني أعوذ بك من الكسل وأعوذ بك من عذاب في النار وعذاب في القبر"
        "اللهم إني أعوذ بك من شر ما في هذا اليوم وشر ما بعده"

         "أصبحنا وأصبح الملك لله",
          "اللهم بك أصبحنا وبك أمسينا",
          "أصبحنا على فطرة الإسلام",
          "أستغفر الله وأتوب إليه",
          "سبحان الله وبحمده",
          "اللهم إني أسألك خير هذا اليوم",
          "رضيت بالله ربًا وبالإسلام دينًا وبمحمد ﷺ نبيًا",
          "اللهم اجعلنا من أهل الجنة",
          "اللهم احفظنا من كل شر",
          "اللهم زدنا إيمانًا وتقوى",
          "اللهم اجعل أعمالنا خالصة لوجهك",
          "الحمد لله الذي أعطانا الصحة",
          "اللهم ارحم موتانا وموتى المسلمين",
          "اللهم اجعل يومنا مباركًا",
          "اللهم اجعلنا من الذين يستمعون القول فيتبعون أحسنه"

      ],
      "مساء": [
        "اللهم بك أمسينا وبك أصبحنا وبك نحيا وبك نموت وإليك المصير",
        "أمسينا على فطرة الإسلام وعلى كلمة الإخلاص وعلى دين نبينا محمد صلى الله عليه وسلم",
        "سبحان الله وبحمده سبحان الله العظيم",
        "اللهم إني أسألك خير هذه الليلة فتحها ونصرها ونورها وبركتها وهداه"
        "أمسينا وأمس الملك لله",
        "اللهم بك أمسينا وبك أصبحنا",
        "أمسينا على فطرة الإسلام",
        "أستغفر الله وأتوب إليه",
        "سبحان الله وبحمده",
        "اللهم اجعلنا من عتقائك من النار",
        "رضيت بالله ربًا وبالإسلام دينًا وبمحمد ﷺ نبيًا",
        "اللهم احفظنا وأهلينا وأحبائنا",
        "اللهم اجعلنا من أهل الطاعة",
        "اللهم زدنا شكرًا وحمدًا",
        "اللهم اجعل أعمالنا خالصة لوجهك",
        "الحمد لله على كل نعمة",
        "اللهم اغفر لنا ذنوبنا",
        "اللهم اجعل مساءنا مباركًا",
        "اللهم اجعلنا من الذين يذكرونك دائمًا"
      ]
    };

    return Scaffold(
      appBar: AppBar(title: const Text("📖 أذكار")),
      body: ListView(
        children: azkar.entries.map((entry) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ExpansionTile(
              title: Text(entry.key, style: const TextStyle(fontWeight: FontWeight.bold)),
              children: entry.value.map((text) => ListTile(title: Text(text, style: const TextStyle(fontSize: 18)))).toList(),
            ),
          );
        }).toList(),
      ),
    );
  }
}


 
// ================== أسماء الله ==================
class NamesScreen extends StatelessWidget {
  const NamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final names = [
      "الله","الرحمن","الرحيم","الملك","القدوس","السلام","المؤمن","المهيمن",
      "العزيز","الجبار","المتكبر","الخالق","البارئ","المصور","الغفار","القهار",
      "الوهاب","الرزاق","الفتاح","العليم","القابض","الباسط","الخافض","الرافع",
      "المعز","المذل","السميع","البصير","الحكم","العدل","اللطيف","الخبير",
      "الحليم","العظيم","الغفور","الشكور","العلي","الكبير","الحفيظ","المقيت",
      "الحسيب","الجليل","الكريم","الرقيب","المجيب","الواسع","الحكيم","الودود",
      "المجيد","الباعث","الشهيد","الحق","الوكيل","القوي","المتين","الولي",
      "الحميد","المحصي","المبدئ","المعيد","المحيي","المميت","الحي","القيوم",
      "الواجد","الماجد","الواحد","الصمد","القادر","المقتدر","المقدم","المؤخر",
      "الأول","الآخر","الظاهر","الباطن","الوالي","المتعالي","البر","التواب",
      "المنتقم","العفو","الرؤوف","مالك الملك","ذو الجلال والإكرام","المقسط",
      "الجامع","الغني","المغني","المانع","الضار","النافع","النور","الهادي",
      "البديع","الباقي","الوارث","الرشيد","الصبور"
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 2,
      ),
      itemCount: names.length,
      itemBuilder: (context, index) {
        return Card(
          color: Colors.lightBlue.withOpacity(0.4),
          child: Center(
            child: Text(
              names[index],
              style: const TextStyle(
                fontSize: 30, // ✅ هنا التعديل
              ),
            ),
          ),
        );
      },
    );
  }
}

// ================== QIBLA ==================
class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: FlutterQiblah.androidDeviceSensorSupport(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.data == false) {
          return const Center(child: Text("Device not supported"));
        }

        return StreamBuilder<QiblahDirection>(
          stream: FlutterQiblah.qiblahStream,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final dir = snapshot.data!;

            return Center(
              child: Transform.rotate(
                angle: dir.qiblah * pi / 180 * -1,
                child: const Icon(
                  Icons.navigation,
                  size: 120,
                  color: Color.fromARGB(255, 3, 169, 244),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
