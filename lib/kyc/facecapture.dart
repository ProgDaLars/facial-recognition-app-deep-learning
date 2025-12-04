import 'dart:io';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:rguthesis/kyc/showstatus.dart';
import 'package:rguthesis/utils.dart';
import 'package:camera/camera.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
//import 'package:aws_client/aws_client.dart';

class FaceKYC extends StatefulWidget {
  const FaceKYC({Key? key}) : super(key: key);

  @override
  State<FaceKYC> createState() => _FaceKYCState();
}

class _FaceKYCState extends State<FaceKYC> {
  late String imagePath;
  bool visible = true;
  bool processStatus = false;
  bool actionbtns = false;
  double captureHeight = 450;
  double captureWidth = 200;

/*
  // Initialize the AWS credentials
  final credentials = AwsClientCredentials(
    accessKey: 'YOUR_AWS_ACCESS_KEY',
    secretKey: 'YOUR_AWS_SECRET_KEY',
    region: 'YOUR_AWS_REGION', // e.g., 'us-east-1'
    sessionToken:
        'YOUR_AWS_SESSION_TOKEN', // Optional, if using temporary credentials
  );

  // Create an instance of the AWS client
  final awsClient = AwsClient(
    credentials: credentials,
    endpointUrl:
        'https://dynamodb.YOUR_AWS_REGION.amazonaws.com', // Replace YOUR_AWS_REGION with the appropriate region
    region: 'YOUR_AWS_REGION', // e.g., 'us-east-1'
    service: 'dynamodb',
    signingName: 'dynamodb',
  );
*/
  final String apiUrll =
      'https://eho57qfys1.execute-api.us-east-1.amazonaws.com/prod/verifyapi';
  // final String accessKeyId = '--';
  // final String secretAccessKey = '--';

  Future userVerify() async {
//Input verification
    try {
      if (processStatus == true)
        return toastMessage("Verification in progress, please hold.", "S");
      if (imagePath.isEmpty) {
        return toastMessage(
            "Face capture not found, please take a selfie.", "S");
      } else {
        setState(() {
          processStatus = true;
        });
      }

      //var faceImg = await File(imagePath).readAsBytesSync();
      var apiUrl = Uri.parse(apiUrll);
      //var apiReq = new http.MultipartRequest("POST", apiUrl);
      //var multipartFile = new http.MultipartFile.fromBytes('image_path', faceImg, filename: imagePath);
      //apiReq.files.add(multipartFile);
      Map<String, String> apiHeaders = {
        'Content-Type': 'application/octet-stream',
        //'Content-Type': 'multipart/form-data',
      };
      //final imgLoad = await File(imagePath).readAsBytes();
      List<int> imgB = await (image!).readAsBytes();
      var apiData = {
        'image_path': base64Encode(imgB),
        //'image_path': await File(imagePath).readAsBytes(),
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
        if (jsonResponse['statusCode'] != 200) {
          return toastMessage(jsonResponse['message'], 'L');
          //return toastMessage(jsonResponse.toString(), 'L');
        } else {
          //return toastMessage(jsonResponse.toString(), 'L');
          //final List<Map<String, dynamic>> jsonData = jsonResponse['data'];
          //List<dynamic> jData = jsonData['data'];

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MarkAttendance(
                imageName: image!,
                payload: jsonResponse,
              ),
            ),
          );
        }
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

//imageName: _imageName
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
        title: const Text('Face Recognition for Exam'),
      ),
      body: Stack(
        //fit: StackFit.passthrough,
        //clipBehavior: Clip.none,
        children: <Widget>[
          Column(
            children: [
              //Center(child:
              Container(
                  padding: EdgeInsets.only(top: 5),
                  margin: EdgeInsets.symmetric(horizontal: 50, vertical: 5),
                  child: Text(
                    "Please, capture your face for recognition.",
                    style: TextStyle(
                        color: ColorConst.lightBackground,
                        fontWeight: FontWeight.bold,
                        fontSize: 15),
                    textAlign: TextAlign.center,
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
                    //border: Border.all(color: ColorConst.darkBackground, width: 2, style: BorderStyle.solid)
                  ),
                  margin: EdgeInsets.symmetric(horizontal: 50, vertical: 10),
                  height: captureHeight,
                  width: MediaQuery.of(context).size.width, //captureWidth,
                  child: ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    clipBehavior: Clip.none,
                    child: image == null
                        ? Text("")
                        : Image.file(
                            File(image!.path),
                            height: captureHeight,
                            width: captureWidth,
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
                      TextButton(
                        onPressed: () => {
                          userVerify(),
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: ColorConst.lightBackground,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.0),
                            side: BorderSide(
                                color: ColorConst.darkBorder,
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
                              FontAwesomeIcons.userShield,
                              color: Colors.white,
                              size: 15,
                            ),
                            SizedBox(
                              width: 10.0,
                            ),
                            Text('Verify my face',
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
                          })
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: ColorConst.lightBackground,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5.0),
                            side: BorderSide(
                                color: ColorConst.thinBackground,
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
                              color: Color.fromRGBO(75, 0, 130, 1),
                              size: 15,
                            ),
                            SizedBox(
                              width: 10.0,
                            ),
                            Text('Recapture my face',
                                style: TextStyle(
                                    color: Color.fromRGBO(75, 0, 130, 1),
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
}
