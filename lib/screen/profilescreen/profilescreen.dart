import 'package:flutter/material.dart';
import 'package:whatsappclon/screen/Homescreen/homescreen.dart';

class Profilescreen extends StatelessWidget {
  TextEditingController name = TextEditingController();

  _openBottomSheet(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            height: 200,
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.camera_alt),
                  title: Text("Camera"),
                ),
                ListTile(
                  leading: Icon(Icons.photo),
                  title: Text("Gallery"),
                ),
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 50,
          ),
          Center(
            child: Text(
              "Profile info",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF00A884)),
            ),
          ),
          SizedBox(
            height: 40,
          ),
          Center(
              child: Column(children: [
            Text("Please provide your name and an optional",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                )),
            SizedBox(
              height: 2,
            ),
            Text("profile photo.",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                )),
          ])),
          SizedBox(
            height: 40,
          ),
          GestureDetector(
            onTap: () {
              _openBottomSheet(context);
            },
            child: CircleAvatar(
              radius: 80,
              backgroundColor: Color(0xA1D9D9D9),
              child: Image.asset(
                "assets/images/photo-camera 1.png",
                height: 32,
                width: 32,
              ),
            ),
          ),
          SizedBox(
            height: 30,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 300,
                child: TextField(
                  keyboardType: TextInputType.name,
                  controller: name,
                  decoration: InputDecoration(
                      hintText: "Type your name here",
                      hintStyle: TextStyle(color: Colors.grey),
                      border: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF00A884)),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF00A884)),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF00A884)),
                      )),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              Image.asset("assets/images/happy-face 1.png")
            ],
          )
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.fromLTRB(16, 16, 16, 50),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF00A884), // WhatsApp green
            minimumSize: Size(double.infinity, 50), // full width
          ),
          onPressed: () {
            Navigator.push(
                context, MaterialPageRoute(builder: (context) => Homescreen()));
          },
          child: Text(
            "Next",
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFFFFFF)),
          ),
        ),
      ),
    );
  }
}
