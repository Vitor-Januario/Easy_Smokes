import 'package:flutter/material.dart';
import 'smoke_detail_page.dart';

class SmokeSelectionPage extends StatelessWidget {
  final String mapName;
  final String side;

  const SmokeSelectionPage({
    super.key,
    required this.mapName,
    required this.side,
  });

  @override
  Widget build(BuildContext context) {
    final Map<String, Map<String, List<Map<String, dynamic>>>> smokes = {
      "Mirage": {
        "TR": [
          {
            "name": "Smoke CT (BOMB A)",
            "image": "assets/images/mirage/tr/bomb_a_ct.jpg",
            "gifs": ["assets/gifs/mirage/tr/gif.gif"],
            "zoomImage": "assets/images/mirage/tr/zoom_bomb_a.jpg",
          },
        ],
      },
    };

    final smokeList = smokes[mapName]?[side] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text("$mapName - $side")),
      body: ListView.builder(
        itemCount: smokeList.length,
        itemBuilder: (context, index) {
          final smoke = smokeList[index];

          return ListTile(
            title: Text(smoke["name"]),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SmokeDetailPage(
                    title: smoke["name"],
                    imagePath: smoke["image"],
                    gifPaths: List<String>.from(smoke["gifs"]),
                    zoomImage: smoke["zoomImage"],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
