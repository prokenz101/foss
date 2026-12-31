import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = true; // TODO: Make this default to the user's dark theme preference using dynamic_theme

  Future<void> _toggleTheme() async {
    setState(() {
      _isDark = !_isDark;
    });

    final preferences = await SharedPreferences.getInstance();
    preferences.setBool('isDark', _isDark);
  }

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final preferences = await SharedPreferences.getInstance();
    setState(() {
      _isDark = preferences.getBool('isDark') ?? true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: _isDark ? ThemeData.dark() : ThemeData.light(),
      home: HomeScreen(isDark: _isDark, onToggleTheme: _toggleTheme),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  const HomeScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hello FOSS (Task 0)"),
        actions: [
          IconButton(
            icon: Icon(Icons.light_mode),
            onPressed: () => onToggleTheme(),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Kenz V",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight(700)),
            ),
            const Text(
              "My favorite FOSS app is:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight(500)),
            ),
            const SizedBox(height: 40),
            Image.network(
              "https://getsharex.com/img/ShareX_Logo.png",
              height: 128,
            ),
            const SizedBox(height: 10),
            const Text(
              "ShareX",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight(600)),
            ),
            const SizedBox(height: 20),
            FilledButton(
              child: const Text("Open repo"),
              onPressed: () => openLink("https://github.com/sharex/sharex"),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> openLink(String url) async {
  final Uri uri = Uri.parse(url);

  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    throw Exception("Failed to open repo link");
  }
}
