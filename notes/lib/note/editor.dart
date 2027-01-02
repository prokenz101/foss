import 'package:material_ui/material_ui.dart';

import 'note.dart';

class NoteEditorScreen extends StatefulWidget {
  final Note? note;

  const NoteEditorScreen({super.key, required this.note});

  @override
  State<NoteEditorScreen> createState() => _NoteEditorScreenState();
}

class _NoteEditorScreenState extends State<NoteEditorScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _contentController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController = TextEditingController(
      text: widget.note?.content ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _saveAndQuit() {
    final title = _titleController.text.trim();
    final content = _contentController.text;

    //* This is so we don't save blank notes for no reason
    if (title.isEmpty && content.isEmpty) {
      Navigator.of(context).pop();
      return;
    }

    final timeNow = DateTime.now();
    final result = Note(
      id: widget.note?.id ?? timeNow.millisecondsSinceEpoch,
      title: title.isEmpty ? 'Untitled Note' : title,
      content: content,
      isPinned: widget.note?.isPinned ?? false,
      creationTime: widget.note?.creationTime ?? timeNow,
      lastUpdated: timeNow,
    );

    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (popped, result) {
        if (popped) return;
        _saveAndQuit();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.note == null ? 'New Note' : 'Edit Note'),
          actions: [
            IconButton(onPressed: _saveAndQuit, icon: const Icon(Icons.check)),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  hintText: "Title",
                  border: InputBorder.none,
                ),
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              Expanded(
                child: TextField(
                  controller: _contentController,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Write something...',
                  ),
                  style: TextStyle(fontSize: 18),
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
