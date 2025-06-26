// player.dart
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class Player extends StatefulWidget {
  const Player({super.key});

  @override
  State<Player> createState() => _PlayerState();
}

class _PlayerState extends State<Player> {
  List Songs = [
    {
      "id": 1,
      "name": "thankyou",
      "thumbnail": "https://i.ytimg.com/vi/Zef9JHvMdh8/maxresdefault.jpg",
      "Path": "songs/thankyousong.mp3",
      "artist": "sana Mohaptara",
      "genre": "Romance",
    },
    {
      "id": 2,
      "name": "thankyou1",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "songs/thankyousong1.mp3",
      "artist": "Imagine Dragons",
      "genre": "Romance",
    },
    {
      "id": 3,
      "name": "thankyou3",
      "thumbnail": "https://i.ytimg.com/vi/kyyAPE-acZg/hqdefault.jpg",
      "Path": "song2.mp3",
      "artist": "Sona Mohaptara",
      "genre": "Romance",
    },
  ];
  final audioPlayer = AudioPlayer();
  bool isPlaying = false;
  Duration duration = Duration.zero;
  Duration podition = Duration.zero;

  @override
  void initState() {
    super.initState();

    audioPlayer.onPlayerStateChanged.listen((state) {
      setState(() {
        isPlaying = state == PlayerState.playing;
        print(isPlaying);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final routes =
        ModalRoute.of(context)?.settings.arguments as Map<String, int>;
    var i = routes['index']?.toInt();
    return Scaffold(
      appBar: AppBar(
        title: Text("Music Player $routes"),
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        color: Colors.grey,
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20),
              child: Image.network(Songs[i ?? 0]["thumbnail"], width: 500),
            ),
            Slider(
              min: 0,
              max: duration.inSeconds.toDouble(),
              value: podition.inSeconds.toDouble(),
              onChanged: (value) async {},
            ),
            CircleAvatar(
              child: IconButton(
                onPressed: () async {
                  if (isPlaying == false) {
                    await audioPlayer.play(AssetSource(Songs[i ?? 0]["Path"]));
                  } else {
                    await audioPlayer.pause();
                  }
                },
                icon: Icon(isPlaying == false ? Icons.play_arrow : Icons.pause),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
