import 'package:flutter/material.dart';
import 'package:musicapp/utlis/song_data.dart';
import 'player_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🎨 Gradient AppBar
      appBar: AppBar(
        title: const Text(
          "🎵 Music App",
          style: TextStyle(
            fontSize: 25.0,
            backgroundColor: Color.fromARGB(0, 245, 245, 248),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 167, 200, 233),
                Color.fromARGB(255, 57, 98, 138),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      // 🎨 Gradient background
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color.fromARGB(255, 124, 147, 167), Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: SongData.songs.length,
          itemBuilder: (context, index) {
            final song = SongData.songs[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PlayerScreen(song: song)),
                );
              },
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                elevation: 6,
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  leading: const CircleAvatar(
                    radius: 28,
                    backgroundColor: Color.fromARGB(255, 122, 182, 197),
                    child: Icon(
                      Icons.music_note,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  title: Text(
                    song.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    "Online Song",
                    style: TextStyle(color: Colors.grey),
                  ),
                  trailing: const Icon(
                    Icons.play_circle_fill,
                    color: Color.fromARGB(255, 69, 72, 75),
                    size: 35,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
