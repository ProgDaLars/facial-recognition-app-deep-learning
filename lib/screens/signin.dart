import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:rguthesis/kyc/facecapture.dart';
import 'package:rguthesis/screens/slider.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:async';

import 'package:rguthesis/utils.dart';

class SigninScreen extends StatefulWidget {
  //const SigninScreen({ required Key key }) : super(key: key);
  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  //bool _rememberMe = false;
  bool processStatus = false;

  // Getting value from TextField widget.
  final stnumHolder = TextEditingController();

  Future userLogin() async {
    String stNum = stnumHolder.text;

//Input verification
    if (processStatus == true) return false;
    if (stNum.isEmpty) {
      return toastMessage("Please enter your student number", "S");
    } else if (int.tryParse(stNum) == true) {
      return toastMessage("Invalid student number", "S");
    } else {
      setState(() {
        processStatus = true;
      });
    }
    final storage = new FlutterSecureStorage();
    await storage.write(key: "fcRguStNum", value: stNum);
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => FaceKYC()));
    setState(() {
      processStatus = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      //body: Center(
      body: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Container(
          padding: EdgeInsets.all(15.0),
          margin: EdgeInsets.only(top: 100),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                'assets/images/rguiconn.jpeg',
                height: 70,
                width: 70,
              ),
              SizedBox(
                height: 20.0,
              ),
              Text(
                'Examination Attendance',
                style: TextStyle(
                    color: Color(0xff141414),
                    fontSize: 22.0,
                    fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 20.0,
              ),
              Text(
                'Enter your student number to proceed',
                style: TextStyle(
                    color: Color(0xff141414),
                    fontSize: 16.0,
                    fontWeight: FontWeight.normal),
                textAlign: TextAlign.center,
              ),
              //],)
              Container(
                child: Column(
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.only(
                          top: 20, bottom: 15, left: 5, right: 5),
                      margin: EdgeInsets.only(top: 30),
                      /*decoration: BoxDecoration(
	                      color: Colors.white,
	                      borderRadius: BorderRadius.circular(5),
	                      boxShadow: [
	                        BoxShadow(
	                          color: Color.fromRGBO(143, 148, 251, .2),
	                          blurRadius: 20.0,
	                          offset: Offset(0, 10)
	                        )
	                      ]
	                    ),*/
                      child: Column(
                        children: <Widget>[
                          TextField(
                            controller: stnumHolder,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(
                                color: Colors.black, fontSize: 16),
                            decoration: InputDecoration(
                              focusedBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                    width: 1.0,
                                    color: Color.fromARGB(255, 99, 23, 74)),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                    width: 1.0,
                                    color: Color.fromARGB(255, 99, 23, 74)),
                              ),
                              contentPadding:
                                  const EdgeInsets.only(top: 5.0, bottom: 11),
                              prefixIcon: Icon(
                                FontAwesomeIcons.userGraduate,
                                color: ColorConst.lightBackground,
                                size: 13.0,
                              ),
                              //hintText: mText,
                              hintStyle: const TextStyle(
                                  color: Colors.black, fontSize: 16),
                              label: Text(
                                "Student number",
                                style: const TextStyle(
                                    fontSize: 17,
                                    color: Color.fromARGB(255, 99, 23, 74)),
                              ),
                              //hintStyle: Styles.placeholderStyle,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    TextButton(
                      onPressed: () => {
                        userLogin(),
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: ColorConst.lightBackground,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          side: BorderSide(
                              color: ColorConst.lightBackground,
                              width: 1.0,
                              style: BorderStyle.solid),
                        ),
                        backgroundColor: ColorConst.lightBackground,
                        //elevation: 2,
                        padding: const EdgeInsets.all(12.0),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        //crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text('Continue',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'OpenSans',
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 50.0,
                    ),
                    Container(
                      alignment: Alignment.center,
                      child: TextButton(
                        onPressed: () => {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => SliderScreen()))
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              FontAwesomeIcons.house,
                              size: 15.0,
                              color: ColorConst.lightBackground,
                            ),
                            SizedBox(
                              width: 5.0,
                            ),
                            Text(
                              "Home",
                              style: TextStyle(
                                  color: ColorConst.lightBackground,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        //  ],)
        //),
        // ),
      ),
    );
  }
}
