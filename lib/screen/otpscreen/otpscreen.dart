import 'package:flutter/material.dart';
import 'package:whatsappclon/screen/profilescreen/profilescreen.dart';
import 'package:whatsappclon/screen/widgets/loginscreen/loginscreen.dart';
import 'package:whatsappclon/screen/widgets/uihelper.dart';

class Otpscreen extends StatelessWidget {
  final String phonenumber;
  Otpscreen({required this.phonenumber});

  TextEditingController otp1controller = TextEditingController();
  TextEditingController otp2controller = TextEditingController();
  TextEditingController otp3controller = TextEditingController();
  TextEditingController otp4controller = TextEditingController();
  TextEditingController otp5controller = TextEditingController();
  TextEditingController otp6controller = TextEditingController();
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
              "Verifying your number",
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF00A884)),
            )),
            SizedBox(
              height: 50,
            ),
            Center(
              child: Column(children: [
                Text("You’ve tried to register $phonenumber",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    )),
                SizedBox(
                  height: 2,
                ),
                Text("recently. Wait before requesting an sms or a call..",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                    )),
                SizedBox(
                  height: 2,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(" with your code",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        )),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => LoginScreen()),
                        );
                      },
                      child: Text("  Wrong number?",
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF00A884))),
                    )
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  UiHelper.Customconainer(otp1controller),
                  SizedBox(
                    width: 10,
                  ),
                  UiHelper.Customconainer(otp2controller),
                  SizedBox(
                    width: 10,
                  ),
                  UiHelper.Customconainer(otp3controller),
                  SizedBox(
                    width: 10,
                  ),
                  UiHelper.Customconainer(otp4controller),
                  SizedBox(
                    width: 10,
                  ),
                  UiHelper.Customconainer(otp5controller),
                  SizedBox(
                    width: 10,
                  ),
                  UiHelper.Customconainer(otp6controller),
                ])
              ]),
            ),
            SizedBox(
              height: 50,
            ),
            Center(
                child: Text("Didn’t receive code? ",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF00A884))))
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
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => Profilescreen()));
            },
            child: Text(
              "Agree and Continue",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFFFFFF)),
            ),
          ),
        ));
  }
}
