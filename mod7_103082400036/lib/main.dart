import 'package:flutter/material.dart';
import 'models/comic.dart';
import 'comic_detail_page.dart';
import 'comic_edit_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Komik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ComicListPage(),
    );
  }
}

class ComicListPage extends StatefulWidget {
  const ComicListPage({super.key});

  @override
  State<ComicListPage> createState() => _ComicListPageState();
}

class _ComicListPageState extends State<ComicListPage> {
  List<Comic> comics = [
    const Comic(
      title: 'Boku no Hero Academia',
      description:
          'Boku no Hero Academia adalah manga karya Kohei Horikoshi tentang perjuangan Izuku Midoriya untuk menjadi pahlawan.',
      category: 'Manga',
    ),
    const Comic(
      title: 'Jujutsu Kaisen',
      description:
          'Jujutsu Kaisen adalah manga karya Gege Akutami yang bercerita tentang Yuji Itadori dan dunia kutukan.',
      category: 'Action',
    ),
  ];

  void _showAddComicDialog() {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    String selectedCategory = comicCategories[0];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Tambah Komik Baru'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Judul',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: descController,
                      decoration: const InputDecoration(
                        labelText: 'Deskripsi',
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButton<String>(
                      value: selectedCategory,
                      isExpanded: true,
                      items: comicCategories.map((cat) {
                        return DropdownMenuItem(
                          value: cat,
                          child: Text(cat),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedCategory = value;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Batal'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.trim().isNotEmpty &&
                        descController.text.trim().isNotEmpty) {
                      setState(() {
                        comics.add(
                          Comic(
                            title: titleController.text.trim(),
                            description: descController.text.trim(),
                            category: selectedCategory,
                          ),
                        );
                      });
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Tambah'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _goToEditPage(int index) async {
    final updatedComic = await Navigator.push<Comic>(
      context,
      MaterialPageRoute(
        builder: (context) => ComicEditPage(comic: comics[index]),
      ),
    );

    if (updatedComic != null) {
      setState(() {
        comics[index] = updatedComic;
      });
    }
  }

  void _deleteComic(int index) {
    final deletedTitle = comics[index].title;
    setState(() {
      comics.removeAt(index);
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text("Data '$deletedTitle' sudah dihapus"),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Komik'),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: comics.length,
        itemBuilder: (context, index) {
          final comic = comics[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ComicDetailPage(comic: comic),
                  ),
                );
              },
              onLongPress: () => _goToEditPage(index),
              onDoubleTap: () => _deleteComic(index),
              child: ListTile(
                leading: const Icon(
                  Icons.book,
                  color: Colors.blue,
                ),
                title: Text(comic.title),
                subtitle: Text(comic.category),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () => _goToEditPage(index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteComic(index),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddComicDialog,
        child: const Icon(Icons.add),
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