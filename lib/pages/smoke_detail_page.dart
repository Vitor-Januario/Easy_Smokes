import 'package:flutter/material.dart';

class SmokeDetailPage extends StatelessWidget {
  final String title;
  final String imagePath;
  final List<String> gifPaths;
  final String zoomImage;

  const SmokeDetailPage({
    super.key,
    required this.title,
    required this.imagePath,
    required this.gifPaths,
    required this.zoomImage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 16),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Onde a smoke cai:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Image.asset(imagePath, fit: BoxFit.cover),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Como fazer:\nPular e soltar a smoke no ar",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            Image.asset(zoomImage, fit: BoxFit.cover),

            const SizedBox(height: 10),

            ...gifPaths.map(
              (gif) => Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Image.asset(gif, fit: BoxFit.cover),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
