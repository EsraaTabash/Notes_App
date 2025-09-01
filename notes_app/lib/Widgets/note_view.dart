import 'package:flutter/material.dart';
import 'package:notes_app/models/note_model.dart';

class NoteView extends StatelessWidget {
  final Note note;
  final int index;
  final Function(int) onNoteDeleted;
  const NoteView({
    super.key,
    required this.note,
    required this.index,
    required this.onNoteDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Note View"),
        actions: [
          IconButton(
            tooltip: 'حذف',
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  final cs = Theme.of(context).colorScheme;
                  return AlertDialog(
                    title: const Text("حذف الملاحظة؟"),
                    content: Text("سيتم حذف: ${note.title}"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text("إلغاء"),
                      ),
                      FilledButton.tonal(
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            cs.errorContainer,
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            cs.onErrorContainer,
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                          onNoteDeleted(index);
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تم حذف الملاحظة')),
                          );
                        },
                        child: const Text("حذف"),
                      ),
                    ],
                  );
                },
              );
            },
            icon: const Icon(Icons.delete),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(note.title, style: TextStyle(fontSize: 26)),
            SizedBox(height: 10),
            Text(note.body, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
