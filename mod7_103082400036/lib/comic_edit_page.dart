import 'package:flutter/material.dart';
import 'models/comic.dart';

class ComicEditPage extends StatefulWidget {
  final Comic comic;

  const ComicEditPage({super.key, required this.comic});

  @override
  State<ComicEditPage> createState() => _ComicEditPageState();
}

class _ComicEditPageState extends State<ComicEditPage> {
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.comic.title);
    _descController = TextEditingController(text: widget.comic.description);
    _selectedCategory = widget.comic.category;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _saveChanges() {
    if (_titleController.text.trim().isEmpty ||
        _descController.text.trim().isEmpty) {
      return;
    }

    final updatedComic = Comic(
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      category: _selectedCategory,
    );

    Navigator.pop(context, updatedComic);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Komik'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
              ),
            ),
            const SizedBox(height: 16),
            DropdownButton<String>(
              value: _selectedCategory,
              isExpanded: true,
              items: comicCategories.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Text(cat),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedCategory = value;
                  });
                }
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveChanges,
              child: const Text('Perbarui'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Text(
            'I Gede Putu Artha Jaya - 103082400036',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15),
          ),
        ),
      ),
    );
  }
}