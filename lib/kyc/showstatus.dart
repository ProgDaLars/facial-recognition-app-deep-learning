import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:rguthesis/screens/adminoption.dart';
import 'package:rguthesis/utils.dart';
import 'package:camera/camera.dart';

class MarkAttendance extends StatefulWidget {
  final XFile? imageName;
  final Map<String, dynamic>? payload;
  const MarkAttendance({Key? key, required this.imageName, this.payload})
      : super(key: key);

  @override
  State<MarkAttendance> createState() => _MarkAttendanceState();
}

class _MarkAttendanceState extends State<MarkAttendance> {
  late String imagePath;
  bool visible = true;
  bool processStatus = false;
  bool actionbtns = false;
  double captureHeight = 180;
  double captureWidth = 180;

  String? _selGender;
  String? _selCourse;

  @override
  Widget build(BuildContext context) {
    final fileImage = FileImage(File(widget.imageName!.path));
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color.fromARGB(255, 252, 250, 250), //Colors.white,
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 252, 250, 250),
          foregroundColor: ColorConst.lightBackground,
          elevation: 0.0,
          title: const Text('Attendance Status'),
        ),
        body: Stack(
          //fit: StackFit.passthrough,
          //clipBehavior: Clip.none,
          children: <Widget>[
            Column(
              children: [
                Align(
                  child: Container(
                    alignment: Alignment.center,
                    margin: EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                    height: captureHeight,
                    width: captureWidth,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        image: DecorationImage(
                          fit: BoxFit.fitWidth,
                          image: fileImage,
                        )),
                  ),
                ),
                Text(
                  "Confidence level: " +
                      widget.payload!['data']['Confidence'].toString() +
                      '%',
                  style: TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 15,
                  ),
                  textAlign: TextAlign.center,
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 30, vertical: 0),
                  child: Column(
                    //mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        height: 2,
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                            border: Border(
                                bottom: BorderSide(
                                    color: ColorConst.thinBackground))),
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        padding:
                            EdgeInsets.symmetric(horizontal: 10, vertical: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              FontAwesomeIcons.circleCheck,
                              size: 53.0,
                              color: ColorConst.lightBackground,
                            ),
                            SizedBox(
                              height: 5.0,
                            ),
                            Text(
                              "Face verification was successful!",
                              style: TextStyle(
                                fontWeight: FontWeight.normal,
                                fontSize: 19,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: 100.0,
                            child: Text(
                              "Student number: ",
                              style: TextStyle(
                                  color: ColorConst.lightBackground,
                                  fontSize: 15),
                            ),
                          ),
                          SizedBox(
                            width: 5.0,
                          ),
                          Text(
                            widget.payload!['data']['StudentNo'].toString(),
                            style: TextStyle(
                                color: ColorConst.lightBackground,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      divida(),
                      SizedBox(
                        height: 15.0,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: 100.0,
                            child: Text(
                              "Full name: ",
                              style: TextStyle(
                                  color: ColorConst.lightBackground,
                                  fontSize: 15),
                            ),
                          ),
                          SizedBox(
                            width: 5.0,
                          ),
                          Text(
                            widget.payload!['data']['FullName'].toString(),
                            style: TextStyle(
                                color: ColorConst.lightBackground,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      divida(),
                      SizedBox(
                        height: 15.0,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: 100.0,
                            child: Text(
                              "Course of Study: ",
                              style: TextStyle(
                                  color: ColorConst.lightBackground,
                                  fontSize: 15),
                            ),
                          ),
                          SizedBox(
                            width: 5.0,
                          ),
                          Text(
                            widget.payload!['data']['Course'].toString(),
                            style: TextStyle(
                                color: ColorConst.lightBackground,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      divida(),
                      SizedBox(
                        height: 15.0,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: 100.0,
                            child: Text(
                              "Exam Title: ",
                              style: TextStyle(
                                  color: ColorConst.lightBackground,
                                  fontSize: 15),
                            ),
                          ),
                          SizedBox(
                            width: 5.0,
                          ),
                          Text(
                            widget.payload!['data']['Exam'].toString(),
                            style: TextStyle(
                                color: ColorConst.lightBackground,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      divida(),
                      SizedBox(
                        height: 15.0,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            width: 100.0,
                            child: Text(
                              "Gender: ",
                              style: TextStyle(
                                  color: ColorConst.lightBackground,
                                  fontSize: 15),
                            ),
                          ),
                          SizedBox(
                            width: 5.0,
                          ),
                          Text(
                            widget.payload!['data']['Gender'].toString(),
                            style: TextStyle(
                                color: ColorConst.lightBackground,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      divida(),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(top: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "You have been marked present!",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 19,
                            color: ColorConst.lightBackground),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 5,
                      ),
                      Container(
                        width: 100,
                        child: TextButton(
                          onPressed: () => {
                            //exit(0),
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => AdminOption()))
                          },
                          style: TextButton.styleFrom(
                            //foregroundColor: Colors.white,
                            backgroundColor: ColorConst.lightBackground,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Close",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget divida() {
    return Container(
      height: 2,
      margin: EdgeInsets.only(top: 10),
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade300))),
    );
  }
}
