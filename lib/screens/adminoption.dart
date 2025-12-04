import 'package:flutter/material.dart';
import 'package:rguthesis/kyc/facecapture.dart';
import 'package:rguthesis/kyc/facecapture_stf.dart';
import 'package:rguthesis/utils.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'attendancelist.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// ignore: use_key_in_widget_constructors
class AdminOption extends StatefulWidget {
  //const AdminOption({required Key key}) : super(key: key);
//857964021
  @override
  _AdminOptionState createState() => _AdminOptionState();
}

class _AdminOptionState extends State<AdminOption> {
  Object? jayson = null;
  @override
  void initState() {
    super.initState();
    //navigatetohome(context, 'dash');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 252, 250, 250),
        foregroundColor: ColorConst.lightBackground,
        elevation: 0.0,
        title: const Text('Task Selection'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              //height: 150,
              width: 300,
              color: Colors.transparent,
              child: Column(
                children: [
                  TextButton(
                    onPressed: () => {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FaceCapture())),
                      setState(() {})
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
                      backgroundColor: ColorConst.thinnerBackground,
                      //elevation: 2,
                      padding: const EdgeInsets.all(12.0),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(
                          FontAwesomeIcons.userPlus,
                          color: Color.fromARGB(255, 99, 23, 74),
                          size: 15,
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Text('Register a student',
                            style: TextStyle(
                                color: Color.fromARGB(255, 99, 23, 74),
                                fontFamily: 'OpenSans',
                                fontSize: 16.0,
                                fontWeight: FontWeight.normal)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  TextButton(
                    onPressed: () => {
                      /*Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => AttendaceRecords(jsonDat: ,))), */
                      fetchData(),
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
                      backgroundColor: ColorConst.thinnerBackground,
                      //elevation: 2,
                      padding: const EdgeInsets.all(12.0),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(
                          FontAwesomeIcons.table,
                          color: Color.fromARGB(255, 99, 23, 74),
                          size: 15,
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Text('View Attendance records',
                            style: TextStyle(
                                color: Color.fromARGB(255, 99, 23, 74),
                                fontFamily: 'OpenSans',
                                fontSize: 16.0,
                                fontWeight: FontWeight.normal)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  TextButton(
                    onPressed: () => {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => FaceKYC())),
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
                      children: <Widget>[
                        Icon(
                          FontAwesomeIcons.camera,
                          color: Colors.white,
                          size: 15,
                        ),
                        SizedBox(
                          width: 10.0,
                        ),
                        Text('Verify a student',
                            style: TextStyle(
                                color: Colors.white,
                                fontFamily: 'OpenSans',
                                fontSize: 16.0,
                                fontWeight: FontWeight.normal)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future fetchData() async {
    var apiData = {
      'image_path': 'd',
      //'image_path': await File(imagePath).readAsBytes(),
    };
    Map<String, String> apiHeaders = {
      'Content-Type': 'application/octet-stream',
      //'Content-Type': 'multipart/form-data',
    };

    var apiUrl = Uri.parse(
        'https://379o5q9k4d.execute-api.us-east-1.amazonaws.com/prod/fetchrecords');
    var response = await http.post(apiUrl,
        body: json.encode(apiData), headers: apiHeaders); //.then((response){
    //var response = await apiReq.send();
    var jsonResponse;
    //var jsonResponse = await response.stream.bytesToString();
    if (response.body.isNotEmpty) {
      jsonResponse = json.decode(response.body);
      if (jsonResponse['statusCode'] != 200) {
        return toastMessage(jsonResponse['message'].toString(), 'L');
        //return toastMessage(jsonResponse.toString(), 'L');
      } else {
        final Map<String, dynamic> jsonMap = jsonDecode(response.body);
        List<dynamic> jData = jsonMap['message'];
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => AttendaceRecords(
                      jsonDat: jData.cast<Map<String, dynamic>>(),
                    )));
        //return toastMessage(jsonResponse.toString(), 'L');
      }
    } else {
      return toastMessage('Empty body returned', 'L');
    }
  }
}
