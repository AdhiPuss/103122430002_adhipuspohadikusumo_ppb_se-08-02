import 'package:flutter/material.dart';
import 'comic_detail_page.dart';
import 'comic_edit_page.dart';

void main() {
  runApp(const MyApp());
}

class Comic {
  String title;
  String description;
  String category;

  Comic({
    required this.title,
    required this.description,
    required this.category,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ComicPage(),
    );
  }
}

class ComicPage extends StatefulWidget {
  const ComicPage({super.key});

  @override
  State<ComicPage> createState() => _ComicPageState();
}

class _ComicPageState extends State<ComicPage> {

  final List<String> categories = [
    'Manga',
    'Action',
    'Fantasy',
  ];

  final List<Comic> comics = [];

  void addComic() {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();

    String selectedCategory = categories[0];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Tambah Komik Baru'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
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
                      setDialogState(() {
                        selectedCategory = value!;
                      });
                    },
                  ),
                ],
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Cancel'),
                ),

                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.trim().isEmpty ||
                        descriptionController.text.trim().isEmpty) {
                      return;
                    }

                    setState(() {
                      comics.add(
                        Comic(
                          title: titleController.text,
                          description: descriptionController.text,
                          category: selectedCategory,
                        ),
                      );
                    });

                    Navigator.pop(context);
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      titleController.dispose();
      descriptionController.dispose();
    });
  }

  void editComic(int index) async {
    final updatedComic = await Navigator.push<Comic>(
      context,
      MaterialPageRoute(
        builder: (context) => ComicEditPage(
          comic: comics[index],
        ),
      ),
    );

    if (updatedComic != null) {
      setState(() {
        comics[index] = updatedComic;
      });
    }
  }

  void deleteComic(int index) {
    String deletedTitle = comics[index].title;

    setState(() {
      comics.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$deletedTitle berhasil terhapus',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Komik'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: ListView.builder(
        itemCount: comics.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onDoubleTap: () {
              deleteComic(index);
            },

            child: Card(
              child: ListTile(
                leading: const Icon(
                  Icons.book,
                  color: Colors.blue,
                ),

                title: Text(comics[index].title),
                subtitle: Text(comics[index].category),

                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ComicDetailPage(
                        comic: comics[index],
                      ),
                    ),
                  );
                },

                onLongPress: () {
                  editComic(index);
                },
              ),
            ),
          );
        },
      ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: addComic,
        child: const Icon(Icons.add),
      ),
    );
  }
}
