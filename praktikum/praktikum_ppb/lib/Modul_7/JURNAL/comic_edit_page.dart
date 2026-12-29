
import 'package:flutter/material.dart';
import 'main.dart';

class ComicEditPage extends StatefulWidget {
  final Comic comic;

  const ComicEditPage({
    super.key,
    required this.comic,
  });

  @override
  State<ComicEditPage> createState() => _ComicEditPageState();
}

class _ComicEditPageState extends State<ComicEditPage> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  final List<String> categories = [
    'Manga',
    'Action',
    'Fantasy',
  ];

  late String selectedCategory;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.comic.title,
    );

    descriptionController = TextEditingController(
      text: widget.comic.description,
    );

    selectedCategory = widget.comic.category;
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void updateComic() {
    if (titleController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty) {
      return;
    }

    final updatedComic = Comic(
      title: titleController.text,
      description: descriptionController.text,
      category: selectedCategory,
    );

    Navigator.pop(context, updatedComic);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Komik'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Judul',
              ),
            ),

            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
              ),
            ),

            DropdownButtonFormField<String>(
              initialValue: selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Kategori',
              ),
              items: categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: updateComic,
              child: const Text('Perbarui'),
            ),
          ],
        ),
      ),
    );
  }
}
