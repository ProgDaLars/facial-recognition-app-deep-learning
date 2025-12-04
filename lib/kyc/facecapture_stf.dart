import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:rguthesis/utils.dart';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
//import 'package:aws_client/aws_client.dart';

class FaceCapture extends StatefulWidget {
  const FaceCapture({Key? key}) : super(key: key);

  @override
  State<FaceCapture> createState() => _FaceCaptureState();
}

class _FaceCaptureState extends State<FaceCapture> {
  late String imagePath;
  bool visible = true;
  bool processStatus = false;
  bool actionbtns = false;
  double captureHeight = 450;
  double captureWidth = 200;

  String? _selGender;
  String? _selCourse;
  final String apiUrll =
      'https://y9fcz7ey4d.execute-api.us-east-1.amazonaws.com/prod/loadface';
  final stnumHolder = TextEditingController();
  final nameHolder = TextEditingController();
  Future userRegister() async {
//Input verification
    try {
      String stNum = stnumHolder.text;
      String stName = nameHolder.text;

      if (processStatus == true)
        return toastMessage("Face registration in progress, please hold.", "S");
      if (imagePath.isEmpty) {
        return toastMessage(
            "Face capture not found, please take a selfie.", "S");
      } else if (stnumHolder.toString().isEmpty ||
          nameHolder.toString().isEmpty ||
          _selCourse == null ||
          _selGender == null) {
        return toastMessage("Please fill in all student's details.", "S");
      } else if (_selCourse.toString() == 'Select course' ||
          _selGender.toString() == 'Select gender') {
        return toastMessage("Please select student's course and gender.", "S");
      } else {
        setState(() {
          processStatus = true;
        });
      }
      var apiUrl = Uri.parse(apiUrll);
      Map<String, String> apiHeaders = {
        'Content-Type': 'application/octet-stream',
        //'Content-Type': 'multipart/form-data',
      };
      //final imgLoad = await File(imagePath).readAsBytes();
      List<int> imgB = await (image!).readAsBytes();
      var apiData = {
        'image': base64Encode(imgB),
        'name': stName,
        'stid': stNum,
        'gender': _selGender,
        'filename': stNum.toString() + '.jpg',
        'course': _selCourse
      };
      var response = await http.post(apiUrl,
          body: json.encode(apiData), headers: apiHeaders); //.then((response){
      //var response = await apiReq.send();
      var jsonResponse;
      //var jsonResponse = await response.stream.bytesToString();
      if (response.body.isNotEmpty) {
        setState(() {
          processStatus = false;
        });
        jsonResponse = json.decode(response.body);
        if (response.statusCode != 200) {
          return toastMessage(jsonResponse.toString(), 'L');
        } else {
          return toastMessage(jsonResponse['message'], 'L');
        }
        //return toastMessage(jsonResponse.toString(), 'L');
      } else {
        return toastMessage("Empty response body returned", "S");
      }
    } catch (e) {
      setState(() {
        processStatus = false;
      });
      return toastMessage("Error: ${e}", "S");
    }
  }

  List<CameraDescription>? cameras; //list out the camera available
  CameraController? controller; //controller for camera
  XFile? image; //for caputred image

  @override
  void initState() {
    loadCamera();
    //onNewCameraSelected(cameras);
    super.initState();
  }

  @override
  void dispose() {
    controller!.dispose();
    super.dispose();
  }

  loadCamera() async {
    cameras = await availableCameras();
    if (cameras != null) {
      controller = CameraController(cameras![1], ResolutionPreset.high);
      //cameras[0] = first camera, change to 1 to another camera
      controller!.initialize().then((_) {
        if (!mounted) {
          return;
        }
        setState(() {});
      });
    } else {
      toastMessage("Unable to fetch camera!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 252, 250, 250), //Colors.white,
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 252, 250, 250),
        foregroundColor: ColorConst.lightBackground,
        elevation: 0.0,
        title: const Text('Students Face Register'),
      ),
      body: Stack(
        //fit: StackFit.passthrough,
        //clipBehavior: Clip.none,
        children: <Widget>[
          Column(
            children: [
              //Center(child:
              Container(
                  padding: EdgeInsets.only(top: 4),
                  margin: EdgeInsets.symmetric(horizontal: 50, vertical: 3),
                  child: Visibility(
                    visible: visible,
                    child: Text(
                      "Use this to capture student's face.",
                      style: TextStyle(
                          color: ColorConst.lightBackground,
                          fontWeight: FontWeight.bold,
                          fontSize: 15),
                      textAlign: TextAlign.center,
                    ),
                  )),
              Visibility(
                visible: visible,
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    //border: Border.all(color: ColorConst.darkBackground, width: 2, style: BorderStyle.solid)
                  ),
                  margin: EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                  height: captureHeight,
                  width: MediaQuery.of(context).size.width, //captureWidth,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    clipBehavior: Clip.none,
                    child: controller == null
                        ? Center(
                            child: Text(
                            "Loading Camera...",
                            style: TextStyle(
                                color: ColorConst.lightBackground,
                                fontWeight: FontWeight.bold),
                          ))
                        : !controller!.value.isInitialized
                            ? //AspectRatio(
                            //center
                            //aspectRatio: 1 / controller!.value.aspectRatio,
                            CircularProgressIndicator()
                            //)
                            : AspectRatio(
                                //center
                                aspectRatio: 1 / controller!.value.aspectRatio,
                                child: CameraPreview(controller!)),
                  ),
                ),
              ),

              //]),
              //Center(
              Visibility(
                visible: !visible,
                child: Container(
                  //show captured image
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.grey.shade200,
                      border: Border.all(
                          color: ColorConst.lightBackground,
                          width: 1,
                          style: BorderStyle.solid)
                      //border: Border.all(color: ColorConst.darkBackground, width: 2, style: BorderStyle.solid)
                      ),
                  margin: EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                  height: 250, //captureHeight,
                  width: MediaQuery.of(context).size.width, //captureWidth,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    clipBehavior: Clip.none,
                    child: image == null
                        ? Text("")
                        : Image.file(
                            File(image!.path),
                            height: captureHeight / 1,
                            width: captureWidth / 1,
                          ),
                    //display captured image
                  ),
                ),
              ),
              Visibility(
                visible: actionbtns,
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 50, vertical: 0),
                  child: Column(
                    //mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextField(
                        controller: stnumHolder,
                        keyboardType: TextInputType.number,
                        style:
                            const TextStyle(color: Colors.black, fontSize: 16),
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
                      SizedBox(
                        height: 10,
                      ),
                      TextField(
                        controller: nameHolder,
                        keyboardType: TextInputType.text,
                        //obscureText: true,
                        style:
                            const TextStyle(color: Colors.black, fontSize: 16),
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
                            FontAwesomeIcons.user,
                            color: ColorConst.lightBackground,
                            size: 13.0,
                          ),
                          //hintText: mText,
                          hintStyle: const TextStyle(
                              color: Colors.black, fontSize: 16),
                          label: Text(
                            "Student name",
                            style: const TextStyle(
                                fontSize: 17,
                                color: Color.fromARGB(255, 99, 23, 74)),
                          ),
                          //hintStyle: Styles.placeholderStyle,
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      _showCourse(),
                      SizedBox(
                        height: 10,
                      ),
                      _showGender(),
                      SizedBox(
                        height: 10,
                      ),
                      TextButton(
                        onPressed: () => {
                          userRegister(),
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
                              FontAwesomeIcons.userPlus,
                              color: Colors.white,
                              size: 15,
                            ),
                            SizedBox(
                              width: 10.0,
                            ),
                            Text('Add to register',
                                style: TextStyle(
                                    color: Colors.white,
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
                          setState(() {
                            visible = true;
                            actionbtns = false;
                            processStatus = false;
                            stnumHolder.clear();
                            nameHolder.clear();
                            _selCourse = null;
                            _selGender = null;
                          })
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
                              FontAwesomeIcons.camera,
                              color: Color.fromARGB(255, 99, 23, 74),
                              size: 15,
                            ),
                            SizedBox(
                              width: 10.0,
                            ),
                            Text('Recapture student',
                                style: TextStyle(
                                    color: Color.fromARGB(255, 99, 23, 74),
                                    fontFamily: 'OpenSans',
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.normal)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      floatingActionButton: Visibility(
        visible: visible,
        child: FloatingActionButton(
          backgroundColor: ColorConst.lightBackground,
          onPressed: () async {
            setState(() {
              visible = false;
            });
            try {
              if (controller != null) {
                //check if contrller is not null
                if (controller!.value.isInitialized) {
                  //check if controller is initialized
                  image = await controller!.takePicture(); //capture image
                  setState(() {
                    //update UI
                    imagePath = image!.path;
                    //toastMessage(imagePath);
                    actionbtns = true;
                  });
                  await controller!.setFlashMode(
                    FlashMode.off,
                  );
                }
              }
            } catch (e) {
              print(e); //show error
            }
          },
          child: Icon(FontAwesomeIcons.camera),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _showGender() {
    List<String> _gender = [
      "Select gender",
      "Male",
      "Female"
    ]; //Not Ported, Ported to MTN
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: ColorConst.lightBackground)),
          child: DropdownButton(
            icon: Icon(
              Icons.arrow_drop_down,
              color: ColorConst.lightBackground,
            ),
            hint: _selGender == null
                ? Text('Select gender',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.0,
                    ))
                : Text(_selGender.toString(),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.0,
                    )),
            isExpanded: true,
            //value: _selectedNetwork,
            underline: Container(),
            items: _gender.map((gender) {
              return DropdownMenuItem<String>(
                value: gender,
                child: Text(gender.toString(),
                    style: TextStyle(
                      color: ColorConst.lightBackground,
                      fontSize: 16.0,
                    )),
              );
            }).toList(),
            onChanged: (gender) {
              setState(() {
                _selGender = gender;
              });
            },
            elevation: 5,
          ),
        ),
      ],
    );
  }

  Widget _showCourse() {
    List<String> _course = [
      "Select course",
      "Data Science (MSc)",
      "Data Science (BSc)",
      "Accounting and Finance (MSc)",
      "Biomedical Science (BSc)",
      "Communication Design (MA)",
      "Cyber Security (MSc)",
      "Engineering (MSc)",
      "Fine Art (BA)",
      "Healthcare Practice (BSc)"
    ]; //Not Ported, Ported to MTN
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 0, horizontal: 15),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: ColorConst.lightBackground)),
          child: DropdownButton(
            icon: Icon(
              Icons.arrow_drop_down,
              color: ColorConst.lightBackground,
            ),
            hint: _selCourse == null
                ? Text('Select course',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.0,
                    ))
                : Text(_selCourse.toString(),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16.0,
                    )),
            isExpanded: true,
            //value: _selectedNetwork,
            underline: Container(),
            items: _course.map((course) {
              return DropdownMenuItem<String>(
                value: course,
                child: Text(course.toString(),
                    style: TextStyle(
                      color: ColorConst.lightBackground,
                      fontSize: 16.0,
                    )),
              );
            }).toList(),
            onChanged: (course) {
              setState(() {
                _selCourse = course;
              });
            },
            elevation: 5,
          ),
        ),
      ],
    );
  }
}
