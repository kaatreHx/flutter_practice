import 'package:flutter/material.dart';

class detailPage extends StatefulWidget {
  const detailPage({super.key});

  @override
  State<detailPage> createState() => _detailPageState();
}

class _detailPageState extends State<detailPage> {
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                color: Colors.green,
                height: size.height / 3,
                width: size.width,
              ),
              const Positioned(
                  left: 20,
                  right: 15,
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 25,
                  )),
              const Positioned(
                  left: 20,
                  right: 15,
                  child: Icon(
                    Icons.share,
                    color: Colors.white,
                    size: 35,
                  )),
              const Positioned(
                  left: 20,
                  right: 15,
                  child: Icon(
                    Icons.play_circle,
                    size: 55,
                    color: Colors.white,
                  ))
            ],
          ),
          Container(
            child: const Text(
              "This is the class before the dashain and we are creating app.",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Padding(padding: EdgeInsets.only(left: 15.0, right: 15)),
        ],
      ),
    );
  }
}
