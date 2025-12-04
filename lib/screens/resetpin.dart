import 'package:flutter/material.dart';
//import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:async';
//import 'package:dart_ipify/dart_ipify.dart';
//import 'package:rguthesis/animations/fadeAnimation.dart';
//import 'package:rguthesis/screens/confirmmail.dart';
//import 'package:rguthesis/screens/dashboard.dart';
//import 'package:rguthesis/screens/forgotpassword.dart';
import 'package:date_field/date_field.dart';

import 'package:rguthesis/utils.dart';

class ResetScreen extends StatefulWidget {
  //final userAction;
  const ResetScreen({Key? key}) : super(key: key);
  @override
  State<ResetScreen> createState() => _ResetScreenState();
}

class _ResetScreenState extends State<ResetScreen> {
  DateTime todayy = DateTime.now();
  bool _rememberMe = false;
  bool processStatus = false;
  var uIP;
  // Getting value from TextField widget.
  final emailHolder = TextEditingController();
  final userPinHolder = TextEditingController();

  var devModel;
  var devID;
  var devOS;
  Future userLogin() async {
//To get vaalue from controller
    String userMail = emailHolder.text;
    String userPass = userPinHolder.text;

//Input verification
    if (userMail.isEmpty || userPass.isEmpty) {
      return toastMessage("Please enter login details", "S");
    }
/*
  final ipv4 = await Ipify.ipv4();
  uIP = ipv4;

  final ipv6 = await Ipify.ipv64();
  if(uIP.toString().isEmpty) uIP = ipv6;

setState(() {
  processStatus = true;
});

var apiUrl = Uri.parse('https://thebizklub.com/tbcapii');
devID = await checkDevice('id');
devOS = await checkDevice('os');
devModel = await checkDevice('model');
var devOSv = await checkDevice('osv');
// Store all data with Param Name.
var apiData = {
  'requestType': 'LOGN',
  'logPassword' : userPass, 
  'logUsername': userMail,
  'deviceModel': devModel,
  'deviceID': devID.toString().toUpperCase(),
  'userIp': uIP,
  'deviceOS': "${devOS} ${devOSv}"
};
Map<String, String> apiHeaders = {
  'Content-Type': 'application/json', 
  //'Accept': 'application/json',
};
// Starting Web API Call
//var response;
var response = await http.post(apiUrl, body: json.encode(apiData), headers: apiHeaders); //.then((response){
  var jsonResponse;
  if(response.body.isNotEmpty) {
    jsonResponse = json.decode(response.body);
  }else{
    setState(() {
      processStatus = false;
    });
    return toastMessage("Empty response body returned","S");
  }

  var respCode = jsonResponse['statusCode'];
  var respMessage = jsonResponse['message'];
  var uName = jsonResponse['requestRef'];
//});
  if(respCode == 100){
    final DateTime logDate = DateTime.now();
    final storage = new FlutterSecureStorage();
    var logDuration = 1;
    if(_rememberMe == true) var logDuration = 5;
    await storage.write(key: "tbkLogMl", value: userMail);
    await storage.write(key: "tbkLogDur", value: logDuration.toString());
    await storage.write(key: "tbkLogDt", value: logDate.toString());
    await storage.write(key: "tbkName", value: uName.toString());
    await storage.write(key: "tbkAcPin", value: userPass.toString().length == 6 ? "YES" : "YESx");
    
    popToast("Login was successful.","S");
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Dashboard()));
  }else if(respCode == 112){
    setState(() {
      processStatus = false;
    });
    regResponse(respMessage,context);
  }else{
    setState(() {
      processStatus = false;
    });
    return toastMessage(respMessage,"L");
  }
*/
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  height: 300,
                  margin: EdgeInsets.all(0),
                  //margin: EdgeInsets.zero,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage('assets/images/background.png'),
                          alignment: Alignment.topCenter,
                          fit: BoxFit.fill)),
                  child: Stack(
                    children: <Widget>[
/*	                  Positioned(
	                    left: 30,
	                    width: 80,
	                    //height: 200,
	                    child: Container(
	                      decoration: BoxDecoration(
	                        image: DecorationImage(
	                          image: AssetImage('assets/images/light-1.png')
	                        )
	                      ),
	                    ),
	                  ),*/
/*	                  Positioned(
	                    left: 140,
	                    width: 80,
	                    height: 150,
	                    child: Container(
	                      decoration: BoxDecoration(
	                        image: DecorationImage(
	                          image: AssetImage('assets/images/light-2.png')
	                        )
	                      ),
	                    ),
	                  ),*/
                      Positioned(
                        right: 40,
                        top: 40,
                        width: 80,
                        height: 150,
                        child: Container(
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image:
                                      AssetImage('assets/images/clock.png'))),
                        ),
                      ),
                      Positioned(
                        child: Container(
                          margin: EdgeInsets.only(top: 0),
                          child: Center(
                            child: Text(
                              "Change Password",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(15.0),
                  child: Column(
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.only(
                            top: 5, bottom: 15, left: 5, right: 5),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                            boxShadow: [
                              BoxShadow(
                                  color: Color.fromRGBO(143, 148, 251, .2),
                                  blurRadius: 20.0,
                                  offset: Offset(0, 10))
                            ]),
                        child: Column(
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.all(10),
                              child: DateTimeFormField(
                                decoration: const InputDecoration(
                                  enabledBorder: UnderlineInputBorder(
                                    borderSide:
                                        BorderSide(color: Color(0xffCA82FF)),
                                  ),
                                  prefixIcon: Icon(
                                    Icons.event,
                                    color: Color(0xff560096),
                                    size: 12,
                                  ),
                                  labelStyle:
                                      TextStyle(color: Color(0xff560096)),
                                  hintStyle:
                                      TextStyle(color: Color(0xff560096)),
                                  errorStyle:
                                      TextStyle(color: Colors.redAccent),
                                  labelText: 'Date of birth',
                                  focusColor: Color(0xff560096),
                                  hoverColor: Color(0xff560096),
                                ),
                                mode: DateTimeFieldPickerMode.date,
                                //dateFormat: DateFormat('dd-MM-yyyy'),
                                autovalidateMode: AutovalidateMode.always,
                                //validator: (e) => (e?.day ?? 0) == 1 ? 'Please not the first day' : null,
                                onDateSelected: (value) {
                                  print(value);
                                },
                              ),
                            ),
                            defaultInputField('New password or pin', '',
                                userPinHolder, 'hidden', 1, 3, true),
                            defaultInputField('Confirm new password or pin', '',
                                userPinHolder, 'hidden', 1, 3, true),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 40,
                      ),
                      materialBtn('Update my password', NIL),
                      SizedBox(
                        height: 30.0,
                      ),
                      Row(
                        //crossAxisAlignment: CrossAxisAlignment.,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                              alignment: Alignment.center,
                              child: Row(
                                children: [
                                  Icon(
                                    appIcons[12], //'Already have an account?',
                                    size: 15.0,
                                    color: ColorConst.darkBackground,
                                  ),
                                  TextButton(
                                    onPressed: () => {
                                      //Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPassScreen()))
                                    },
                                    child: Text(
                                      'Support desk',
                                      style: TextStyle(
                                          color: ColorConst.darkBackground,
                                          fontSize: 15),
                                    ),
                                  ),
                                ],
                              )),
                        ],
                      ),
                      SizedBox(
                        height: 65,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          //  ],)
        ),
        // ),
      ),
    );
  }
}
