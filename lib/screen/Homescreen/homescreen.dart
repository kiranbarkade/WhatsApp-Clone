import 'package:flutter/material.dart';
import 'package:whatsappclon/screen/Homescreen/camearascreen.dart';
import 'package:whatsappclon/screen/Homescreen/chatscreen.dart';
import 'package:whatsappclon/screen/Homescreen/statusscreen.dart';

class Homescreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
            automaticallyImplyLeading: false,
            toolbarHeight: 80,
            title: Text(
              "whatsapp",
              style: TextStyle(
                  color: const Color.fromARGB(255, 249, 249, 249),
                  fontWeight: FontWeight.w600),
            ),
            backgroundColor: (Color(0xFF00A884)),
            actions: [
              IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                  )),
              IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.search,
                    color: Colors.white,
                  )),
              IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.more_vert,
                    color: Colors.white,
                  )),
            ],
            bottom: TabBar(
              indicatorColor: Colors.white,
              tabs: [
                Tab(icon: Icon(Icons.camera_alt_outlined)),
                Tab(
                  text: "CHATS",
                ),
                Tab(
                  text: "STATUS",
                ),
                Tab(
                  text: "CALLS",
                ),
              ],
            )),
        body: TabBarView(
          children: [
            Camearascreen(),
            Chatscreen(),
            Statusscreen(), 
            Camearascreen()
          ],
        ),
      ),
    );
  }
}
