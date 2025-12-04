import 'package:flutter/material.dart';

class Chatscreen extends StatelessWidget {
  final List<Map<String, String>> arrconetent = [
    {
      "userimages":
          "https://media.istockphoto.com/id/1437816897/photo/business-woman-manager-or-human-resources-portrait-for-career-success-company-we-are-hiring.jpg?s=612x612&w=0&k=20&c=tyLvtzutRh22j9GqSGI33Z4HpIwv9vL_MZw_xOE19NQ=",
      "username": "John Doe",
      "message": "Hii, How are you?",
      "time": "10:00 AM",
    },
    {
      "userimages":
          "https://media.istockphoto.com/id/1682296067/photo/happy-studio-portrait-or-professional-man-real-estate-agent-or-asian-businessman-smile-for.jpg?s=612x612&w=0&k=20&c=9zbG2-9fl741fbTWw5fNgcEEe4ll-JegrGlQQ6m54rg=",
      "username": "ramchandra raghu",
      "message": "Hey, what’s up?",
      "time": "09:45 AM",
    },
    {
      "userimages":
          "https://media.licdn.com/dms/image/v2/D5622AQF-8kX5vSLcfA/feedshare-shrink_800/B56ZedvMp3G0Ag-/0/1750698094405?e=2147483647&v=beta&t=kZE8HgqjP5uCO_E3PiK8woSHnyZXWRBN-EagFve0Uf4",
      "username": "pranali paigude",
      "message": "Let’s meet tomorrow!",
      "time": "Yesterday",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView.builder(
          itemCount: arrconetent.length, // ✅ must add this
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                radius: 28,
                backgroundImage:
                    NetworkImage(arrconetent[index]["userimages"]!),
              ),
              title: Text(
                arrconetent[index]["username"]!,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(arrconetent[index]["message"]!),
              trailing: Text(arrconetent[index]["time"]!),
            );
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Color(0xFF00A884),
          child: Icon(
            Icons.message,
            color: Colors.white,
          ),
          onPressed: () {},
        ));
  }
}
