import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:rguthesis/kyc/facecapture.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../utils.dart';
import 'package:rguthesis/screens/signin.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({Key? key}) : super(key: key);
  //const SliderScreen({ required Key key }) : super(key: key);
  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  Future checkLogin() async {
    final storage = new FlutterSecureStorage();
    final stdentNumber = await storage.read(key: "fcRguStNum");
    if (stdentNumber.toString().isEmpty || stdentNumber == null) {
      Navigator.push(
          context,
          MaterialPageRoute(
              //builder: (context) => StartVerify()))
              builder: (context) => SigninScreen()));
    } else {
      Navigator.push(
          context,
          MaterialPageRoute(
              //builder: (context) => StartVerify()))
              builder: (context) => FaceKYC()));
    }
  }

  XFile? nn;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/scbg.jpg"),
                  fit: BoxFit
                      .cover, // You can adjust the fit as per your requirement
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.only(top: 50, left: 10, right: 10),
              child: Text(
                "Mobile App Based Facial Recognition System for Examination Attendance Verification Using Deep Learning\n-\n2213091 - FAMOUS SALAMI\nMSc. Data Science",
                style: TextStyle(
                    fontSize: 17,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: TextButton(
                      onPressed: () => {
                        checkLogin(),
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
                          Text('Login as a student',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontFamily: 'OpenSans',
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20,
                    ),
                    margin: EdgeInsets.only(bottom: 25),
                    child: TextButton(
                      onPressed: () => {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                //builder: (context) => StartVerify()))
                                builder: (context) => StaffSigninScreen()))
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          side: BorderSide(
                              color: Colors.white,
                              width: 1.0,
                              style: BorderStyle.solid),
                        ),
                        backgroundColor: Colors.white,
                        //elevation: 2,
                        padding: const EdgeInsets.all(12.0),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        //crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text('Login as a member of staff',
                              style: TextStyle(
                                  color: Color.fromARGB(255, 99, 23, 74),
                                  fontFamily: 'OpenSans',
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            //),
          ],
        ),
      ),
    );
  }
}
