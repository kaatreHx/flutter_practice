import 'package:demo_application/detailPage.dart';
import 'package:flutter/material.dart';

class dashboard extends StatefulWidget {
  const dashboard({super.key});

  @override
  State<dashboard> createState() => _dashboardState();
}

class _dashboardState extends State<dashboard> {
  horizontalCard(size, heading, date) {
    return Stack(
      children: [
        Container(
          height: size.height / 5,
          width: size.width / 1.5,
          margin: const EdgeInsets.only(left: 10),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15), color: Colors.green),
        ),
        Positioned(
            bottom: 15,
            left: 15,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(heading,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                Text(date,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14))
              ],
            )),
        const Positioned(
            right: 15,
            bottom: 15,
            child: Icon(
              Icons.play_circle,
              color: Colors.white,
              size: 30,
            ))
      ],
    );
  }

  verticalCard(size, heading, date, actionButton) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (context) => const detailPage()),
        );
      },
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                height: 100,
                width: 150,
                margin: const EdgeInsets.only(top: 15, left: 15),
                decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(15)),
              ),
              const Positioned(
                  left: 50,
                  top: 25,
                  child: Icon(
                    Icons.play_circle,
                    color: Colors.white,
                    size: 25,
                  ))
            ],
          ),
          const SizedBox(
            width: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                heading,
                style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
                overflow: TextOverflow.visible,
                maxLines: 2,
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.only(
                        left: 15, right: 15, top: 10, bottom: 10),
                    decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(15)),
                    child: Text(actionButton,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12)),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Text(date,
                      style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(
            height: 60,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                horizontalCard(size, "This is page1", "10th Sep 2025"),
                horizontalCard(size, "This is page2", "11th Sep 2025"),
                horizontalCard(size, "This is page3", "12th Sep 2025"),
                horizontalCard(size, "This is page4", "13th Sep 2025"),
              ],
            ),
          ),
          SizedBox(
            height: size.height / 1.5,
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                children: [
                  verticalCard(size, "This is page1", "10th Sep 2025", "Add"),
                  verticalCard(size, "This is page2", "11th Sep 2025", "Add"),
                  verticalCard(size, "This is page3", "12th Sep 2025", "Add"),
                  verticalCard(size, "This is page4", "13th Sep 2025", "Add"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
