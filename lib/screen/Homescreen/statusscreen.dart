import 'package:flutter/material.dart';

class Statusscreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      children: [
        SizedBox(
          height: 30,
        ),
        Row(
          children: [
            SizedBox(
              width: 10,
            ),
            Text(
              "Status",
              style: TextStyle(
                fontSize: 20,
              ),
            ),
          ],
        )
      ],
    ));
  }
}
