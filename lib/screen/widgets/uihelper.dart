import 'package:flutter/material.dart';

class UiHelper {
  static CustomButton(
      {required VoidCallback callback, required String buttonname}) {
    return SizedBox(
        height: 35,
        width: 300,
        child: ElevatedButton(
          onPressed: () {
            callback();
          },
          child: Text(
            buttonname,
            style: TextStyle(fontSize: 14, color: Colors.white),
          ),
        ));
  }

  static CustomText(
      {required String text,
      required double height,
      Color? color,
      FontWeight? fontWeight}) {
    return Text(text,
        style: TextStyle(
            fontSize: height,
            color: color ?? Colors.black,
            fontWeight: fontWeight));
  }

  static Customconainer(TextEditingController controller) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
          color: Color(0xA1D9D9D9), borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: TextField(
          controller: controller,
          decoration: InputDecoration(border: InputBorder.none),
        ),
      ),
    );
  }
}
