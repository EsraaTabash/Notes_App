// create_note.dart
import 'package:flutter/material.dart';
import 'package:notes_app/models/note_model.dart';

class CreateNote extends StatefulWidget {
  final void Function(Note) onNewNoteCreated;
  const CreateNote({super.key, required this.onNewNoteCreated});

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  bool saving = false;

  bool get isValid =>
      titleController.text.trim().isNotEmpty &&
      bodyController.text.trim().isNotEmpty;

  void _save() {
    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اكتب العنوان والمحتوى أولاً')),
      );
      return;
    }

    setState(() => saving = true);
    FocusScope.of(context).unfocus();

    final note = Note(
      title: titleController.text.trim(),
      body: bodyController.text.trim(),
    );

    widget.onNewNoteCreated(note);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('تم حفظ الملاحظة')));

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("New Note"), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: titleController,
            textInputAction: TextInputAction.next,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            decoration: const InputDecoration(
              hintText: 'العنوان',
              prefixIcon: Icon(Icons.title),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: bodyController,
            minLines: 6,
            maxLines: 12,
            style: const TextStyle(fontSize: 18, height: 1.4),
            decoration: const InputDecoration(
              hintText: 'اكتب قصتك...',
              prefixIcon: Icon(Icons.notes),
              alignLabelWithHint: true,
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 100),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: (!saving && isValid) ? _save : null,
        icon: saving
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.save),
        label: Text(saving ? 'جارِ الحفظ...' : 'حفظ'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }
}
