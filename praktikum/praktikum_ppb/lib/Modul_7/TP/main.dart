import 'dart:developer';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Comic {
  final String title;
  final String category;
  final String description;
  final Color color;

  const Comic({
    required this.title,
    required this.category,
    required this.description,
    required this.color,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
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

  static const double _versionTag = 1.0;
  final Color backgroundColor = const Color(0xFFFFF7FF);
  final List<Comic> comics = [
    Comic(
      title: 'Boku no Hero Academia',
      category: 'Manga',
      description:
          'Boku no Hero Academia adalah manga shōnen Jepang karya Kohei Horikoshi yang mengisahkan tentang Izuku Midoriya, seorang anak tanpa kekuatan di dunia di mana hampir semua orang memilikinya. Ia kemudian bertemu All Might dan mulai perjalanan menjadi pahlawan.',
      color: Colors.yellow,
    ),
    Comic(
      title: 'Jujutsu Kaisen',
      category: 'Manga',
      description:
          'Jujutsu Kaisen adalah manga shōnen Jepang karya Gege Akutami. Bercerita tentang Yuji Itadori yang terlibat dalam dunia kutukan setelah menelan salah satu jari Ryomen Sukuna. Manga ini terbit di Weekly Shonen Jump sejak 2018 dan telah diadaptasi menjadi anime populer.',
      color: Colors.blue,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        title: const Text(
          "AdhiPus's Comic Books",
          style: TextStyle(fontSize: 16),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: ListView.separated(
        itemCount: comics.length,
        separatorBuilder: (context, index) {
          return const Divider(
            height: 1,
            thickness: 1,
          );
        },
        itemBuilder: (context, index) {
          final comic = comics[index];

          return ListTile(
            tileColor: const Color(0xFFFFF7FF),

            leading: CircleAvatar(
              backgroundColor: comic.color,
              radius: 14,
            ),

            title: Text(
              comic.title,
              style: TextStyle(
                color: comic.color,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),

            onTap: () {
              log('Membuka detail ${comic.title}');

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ComicDetailPage(comic: comic);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class ComicDetailPage extends StatelessWidget {
  final Comic comic;

  const ComicDetailPage({
    super.key,
    required this.comic,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FF),

      appBar: AppBar(
        title: Text(
          comic.title,
          style: const TextStyle(fontSize: 14),
        ),
        backgroundColor: comic.color,
        foregroundColor:
            comic.color == Colors.yellow
                ? Colors.black
                : Colors.white,
      ),

      body: SizedBox.expand(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),

            Text(
              comic.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: comic.color,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              comic.category,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              child: Text(
                comic.description,
                textAlign: TextAlign.justify,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black87,
                ),
              ),
            ),

            const Spacer(),

            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: TextButton.styleFrom(
                  foregroundColor: Colors.blue,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize:
                      MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'KEMBALI',
                  style: TextStyle(fontSize: 12),
                ),
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
