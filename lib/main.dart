import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Video {
  String title;
  String category;
  String duration;

  Video({required this.title, required this.category, required this.duration});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Video> videoList = [
    Video(title: "Introduction to Flutter", category: "Programming", duration: "15:30"),
    Video(title: "Advanced Dart Concepts", category: "Programming", duration: "20:45"),
    Video(title: "Mathematics for Beginners", category: "Mathematics", duration: "10:00"),
    Video(title: "History of Ancient Civilizations", category: "History", duration: "25:15"),
    Video(title: "Basic Chemistry Principles", category: "Science", duration: "18:00"),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Educational Video App",
      home: Scaffold(
        appBar: AppBar(
          title: Text('Educational Video App'),
          backgroundColor: Color.fromARGB(255, 155, 94, 253),
          centerTitle: true,
        ),
        body: ListView.builder(
          itemCount: videoList.length,
          itemBuilder: (context, index) {
            final video = videoList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    child: Text(video.title[0]),
                  ),
                  title: Text(video.title),
                  subtitle: Text("Category: ${video.category}, Duration: ${video.duration}"),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Video Details"),
                          content: Text("You are about to watch: ${video.title}"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text("Playing ${video.title}..."),
                                    duration: Duration(seconds: 2),
                                  ),
                                );
                              },
                              child: Text("Watch"),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text("Watch"),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${video.title} is selected"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
                Divider(), // Adds a divider between items for better separation
              ],
            );
          },
        ),
      ),
    );
  }
}