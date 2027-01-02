import 'package:notes/note/note.dart';

class Notebook {
  List<Note> getNotes() {
    return _notebook;
  }

  void addNote(Note note) {
    _notebook.add(note);
  }

  void updateNote(int id, Note newNote) {
    int i = 0;
    for (Note note in _notebook) {
      if (note.id == id) {
        _notebook[i] = newNote;
        break;
      }

      i++;
    }
  }

  final List<Note> _notebook = [
    Note(
      id: 1,
      title: "Passwords",
      content: "Google: abcdef\nOutlook: qwerty\nSpotify: 123456",
      isPinned: false,
      creationTime: DateTime.now(),
      lastUpdated: DateTime.now(),
    ),
    Note(
      id: 2,
      title: "Grocery List",
      content: "1. Milk\n2. Eggs\n3. Bread",
      isPinned: true,
      creationTime: DateTime.now(),
      lastUpdated: DateTime.now(),
    ),
    Note(
      id: 3,
      title: "Speech",
      content: "This is my speech preparation wow it is a very good speech",
      isPinned: false,
      creationTime: DateTime.now(),
      lastUpdated: DateTime.now(),
    ),
  ];
}
