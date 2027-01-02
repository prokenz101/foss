import 'package:material_ui/material_ui.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:notes/note/editor.dart';
import 'package:notes/note/note.dart';
import 'package:notes/note/notebook.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
        ColorScheme lightScheme =
            lightDynamic ?? ColorScheme.fromSeed(seedColor: Colors.deepOrange);
        ColorScheme darkScheme =
            darkDynamic ??
            ColorScheme.fromSeed(
              seedColor: Colors.deepOrange,
              brightness: Brightness.dark,
            );

        return MaterialApp(
          theme: ThemeData(colorScheme: lightScheme, useMaterial3: true),
          darkTheme: ThemeData(colorScheme: darkScheme, useMaterial3: true),
          home: const NotesScreen(),
        );
      },
    );
  }
}

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final _notebook = Notebook();

  Future<void> _openEditor({Note? note}) async {
    final Note? savedNote = await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => NoteEditorScreen(note: note)),
    );

    if (savedNote == null) return;

    setState(() {
      if (note == null) {
        //* If note (the parameter) is null that means it's a new note
        _notebook.addNote(savedNote);
      } else {
        _notebook.updateNote(note.id, savedNote);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final notes = _notebook.getNotes();

    return Scaffold(
      appBar: AppBar(
        title: Text("Notes"),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [IconButton(icon: Icon(Icons.add), onPressed: _openEditor)],
      ),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return Card(
            child: ListTile(
              title: Text(note.title),
              subtitle: Text(
                note.content,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              onTap: () => _openEditor(note: note),
            ),
          );
        },
      ),
    );
  }
}
