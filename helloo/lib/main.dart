import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  final Offset myOffset = const Offset(-20, 0);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        textTheme: Typography.material2021().black.apply(
          fontFamily: 'GoogleSansFlex',
        ),
      ),
      home: Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          title: const Text("My beautiful flowers"),
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 8.0, right: 8.0, bottom: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Flexible(
                child: MiddleWidget(
                  image_path: "assets/images/img.png",
                  image_caption: "Pink flowers on tree",
                ),
              ),
              Flexible(
                child: MiddleWidget(
                  image_path: "assets/images/img2.png",
                  image_caption: "Assortment",
                ),
              ),
              Flexible(
                child: MiddleWidget(
                  image_path: "assets/images/img3.png",
                  image_caption: "Violet flowers",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MiddleWidget extends StatelessWidget {
  const MiddleWidget({
    super.key,
    required this.image_path,
    required this.image_caption,
  });

  final String image_path;
  final String image_caption;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 0.0),
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Image.asset(
            image_path,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Text(
              image_caption,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
