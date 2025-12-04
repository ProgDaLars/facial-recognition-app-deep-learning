//import 'dart:js';
import 'package:device_info_plus/device_info_plus.dart';
//import 'package:js/js.dart';

import 'dart:async';

import 'package:flutter/material.dart';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:rguthesis/screens/signin.dart';
//import 'package:data_connection_checker/data_connection_checker.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fluttertoast/fluttertoast.dart';

import 'package:rguthesis/screens/slider.dart';
import 'package:camera/camera.dart';

//import 'package:esc_pos_utils/esc_pos_utils.dart';
//import 'package:flutter_blue/flutter_blue.dart';
//import 'package:esc_pos_utils/esc_pos_utils.dart';
//import 'package:esc_pos_printer/esc_pos_printer.dart';

class AlertBox {
  static showAlert(var context_, var title, var content) {
    showDialog(
      context: context_,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content.toString()),
          actions: <Widget>[
            TextButton(
              child: const Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
/*
List<ScanResult> scanResult;
String _devicesMsg;

/*
PrinterBluetoothManager _printerManager = PrinterBluetoothManager();
List<PrinterBluetooth> _printerDevices = [];
String _devicesMsg;
BluetoothManager bluetoothManager = BluetoothManager.instance;
*/ */

Future<String> GetDeviceInfoR(var devInfo) async {
  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  if (devInfo == 'model') {
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    devInfo = androidInfo.model;
    if (devInfo == '' || devInfo == null) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      devInfo = iosInfo.utsname.machine;
    }
  }
  if (devInfo == 'id') {
    if (kIsWeb) {
      WebBrowserInfo webInfo = await deviceInfo.webBrowserInfo;
      devInfo = webInfo.vendor! +
          webInfo.userAgent! +
          webInfo.hardwareConcurrency.toString();
    } else {
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        devInfo = androidInfo.androidId;
      } else if (Platform.isIOS) {
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        devInfo = iosInfo.identifierForVendor;
      } else if (Platform.isLinux) {
        LinuxDeviceInfo linuxInfo = await deviceInfo.linuxInfo;
        devInfo = linuxInfo.machineId;
      }
    }
  }
  return devInfo;
  //WebBrowserInfo webBrowserInfo = await deviceInfo.webBrowserInfo;
  //print('Running on ${webBrowserInfo.userAgent}');
}

//=========================================

// ignore: camel_case_types
/*
class uInternet{
  late StreamSubscription<DataConnectionStatus> listener;
  var InternetStatus = "Unknown";
  var contentmessage = "Unknown";

checkConnection(BuildContext context) async{
  listener = DataConnectionChecker().onStatusChange.listen((status) {
    switch (status){
      case DataConnectionStatus.connected:
        InternetStatus = "Connected to the Internet";
        contentmessage = "Connected to the Internet";
        AlertBox.showAlert(context, InternetStatus, contentmessage);
        break;
      case DataConnectionStatus.disconnected:
        InternetStatus = "Internet";
        contentmessage = "Please check your internet connection";
        AlertBox.showAlert(context, InternetStatus, contentmessage);
        break;
    }
  });
  return await DataConnectionChecker().connectionStatus;
}
}
*/
Widget showInputField(var mText, TextEditingController txContrl, var ObType,
    int iconIndex, int inputIndex,
    [bool iEnabled = true]) {
  return Container(
    alignment: Alignment.center,
    //decoration: kBoxde,
    height: 60.0,
    child: TextField(
      controller: txContrl,
      obscureText: ObType == 'hidden' ? true : false,
      enabled: iEnabled,
      //ObType == 'hidden' ? keyboardType: TextInputType.visiblePassword : '',
      //style: Styles.inputLabel, //Styles.inputLabel,
      keyboardType: inputText[inputIndex],
      decoration: InputDecoration(
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(width: 1.5, color: Color(0xff2626ff)),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(width: 1.0, color: Color(0xff2626ff)),
        ),
        contentPadding: const EdgeInsets.only(top: 14.0),
        prefixIcon: Icon(
          appIcons[iconIndex],
          color: const Color(0xff2626ff),
          size: 18,
        ),
        hintText: mText,
        //hintStyle: Styles.placeholderStyle,
      ),
    ),
  );
}

Widget defaultInputField(var pLabel, var mText, TextEditingController txContrl,
    var ObType, int iconIndex, int inputIndex, bool iEnabled) {
  return Container(
    alignment: Alignment.center,
    margin: const EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 5),
    //decoration: kBoxde,
    //height: 70.0,
    child: TextField(
      controller: txContrl,
      obscureText: ObType == 'hidden' ? true : false,
      enabled: iEnabled,
      keyboardType: inputText[inputIndex],
      style: const TextStyle(color: Colors.black, fontSize: 16),
      decoration: InputDecoration(
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(width: 1.0, color: Color(0xffCA82FF)),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(width: 1.0, color: Color(0xffCA82FF)),
        ),
        contentPadding: const EdgeInsets.only(top: 5.0, bottom: 11),
        prefixIcon: Icon(
          appIcons[iconIndex],
          color: const Color(0xff560096),
          size: 10.0,
        ),
        hintText: mText,
        hintStyle: const TextStyle(color: Colors.black, fontSize: 16),
        label: Text(
          pLabel,
          style: const TextStyle(fontSize: 16, color: Color(0xff560096)),
        ),
        //hintStyle: Styles.placeholderStyle,
      ),
    ),
  );
}

List<IconData> appIcons = [
// The underscore declares a variable as private in dart.
  FontAwesomeIcons.envelope, //0
  FontAwesomeIcons.lock, //1
  FontAwesomeIcons.briefcase, //2
  FontAwesomeIcons.user, //3
  FontAwesomeIcons.mobileScreen, //4
  FontAwesomeIcons.key, //5
  FontAwesomeIcons.circleUser, //6
  FontAwesomeIcons.gears, //7
  FontAwesomeIcons.circleCheck, //8
  FontAwesomeIcons.laptop, //9
  FontAwesomeIcons.code, //10
  FontAwesomeIcons.table, //11
  Icons.support_agent, //12
  FontAwesomeIcons.signOutAlt, //13
  FontAwesomeIcons.userPlus, //14
  FontAwesomeIcons.whatsapp, //15
  FontAwesomeIcons.telegram, //16
  FontAwesomeIcons.phone, //17
  FontAwesomeIcons.moneyBill, //18
  FontAwesomeIcons.ban, //19
  FontAwesomeIcons.fileAlt, //20
  FontAwesomeIcons.at, //21
  FontAwesomeIcons.handshake, //22
  FontAwesomeIcons.circleInfo, //23
  FontAwesomeIcons.nairaSign, //24
  FontAwesomeIcons.keyboard, //25
  FontAwesomeIcons.wifi, //26
  FontAwesomeIcons.barcode, //27
  FontAwesomeIcons.locationPin, //28
  FontAwesomeIcons.circleQuestion, //29
  FontAwesomeIcons.signInAlt, //30
  FontAwesomeIcons.idCard //31
];

List<TextInputType> inputText = [
// The underscore declares a variable as private in dart.
  TextInputType.text,
  TextInputType.emailAddress,
  TextInputType.visiblePassword,
  TextInputType.number,
];

Color hexToColor(String hex) {
  assert(RegExp(r'^#([0-9a-fA-F]{6})|([0-9a-fA-F]{8})$').hasMatch(hex),
      'hex color must be #rrggbb or #rrggbbaa');

  return Color(
    int.parse(hex.substring(1), radix: 16) +
        (hex.length == 7 ? 0xff000000 : 0x00000000),
  );
}

class ColorConst {
  static Color lightBorder = Color(0xffCA82FF); //980CFF
  static Color darkBorder = Color(0xff4B0082);
  static Color appPrimaryColor = Color(0xff560096);
  static Color lightBackground = Color.fromARGB(255, 99, 23, 74);
  static Color darkBackground = Color(0xffC26EFF);
  static Color thinBackground = Color(0xffF4E4FF);
  static Color thinnerBackground = Color(0xffFCF8FF);
}

Widget actionBtn(var mText, Function actionFn) {
  return Container(
    padding: const EdgeInsets.only(top: 25.0, bottom: 10),
    width: double.infinity,
    child: ElevatedButton(
      onPressed: () => {actionFn()},
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5.0),
        ),
        backgroundColor: const Color(0xff2626ff),
        elevation: 6,
        padding: const EdgeInsets.symmetric(vertical: 15.0),
      ),
      child: Text(mText.toString(),
          style: const TextStyle(
              color: Colors.white,
              fontFamily: 'OpenSans',
              fontSize: 16.0,
              fontWeight: FontWeight.normal)),
    ),
  );
}

Future NIL() async {}
Future SignIn(context) async {
  return Navigator.push(
      context, MaterialPageRoute(builder: (context) => SigninScreen()));
}

Widget materialBtn(var mText, Function actionFn) {
  return Container(
    height: 45,
    decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        gradient: LinearGradient(colors: [
          ColorConst.appPrimaryColor,
          ColorConst.darkBackground,
        ])),
    child: MaterialButton(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      //shape: const StadiumBorder(),
      child: Center(
          child: Text(
        mText.toString(),
        style: TextStyle(
            color: Colors.white, fontSize: 17, fontWeight: FontWeight.normal),
      )),
      onPressed: () {
        actionFn();
      },
    ),
  );
}

Widget textBtn(
    var mText, int iconNumber, Color Kolour, String actionStr, context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
          alignment: Alignment.center,
          child: Row(
            children: [
              Icon(
                appIcons[iconNumber], //'Already have an account?',
                size: 15.0,
                color: ColorConst.darkBackground,
              ),
              TextButton(
                onPressed: () => {
                  //Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotPassScreen()))
                  actionString(actionStr, context),
                },
                child: Text(
                  mText.toString(),
                  style: TextStyle(color: Kolour, fontSize: 15),
                ),
              ),
            ],
          )),
    ],
  );
}

Future actionString(String action, context) async {
  //Future onItemTapped(String index) async{
  //selectedIndex = index;
  switch (action) {
    case 'signin':
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => SigninScreen()));
      break;
    default:
    //return Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Dashboard()));
  }
}

Widget BottomBar(int curIndx, context) {
  int selectedIndex = 0;
  Future onItemTapped(int index) async {
    selectedIndex = index;
    switch (selectedIndex) {
      case 0:
        //return curIndx == selectedIndex ? null : Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Dashboard()));
        break;
      case 1:
        //return curIndx == selectedIndex ? null : Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Support()));
        break;
      case 2:
        //return curIndx == selectedIndex ? null : Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>FundWallet()));
        break;
      case 3:
        //return curIndx == selectedIndex ? null : Navigator.push(context, MaterialPageRoute(builder: (context)=>Transactions()));
        break;
      case 4:
        //return curIndx == selectedIndex ? null : Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>DoMoreScreen()));
        break;
      default:
      //return Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Dashboard()));
    }
  }

  return BottomNavigationBar(
    currentIndex: curIndx,
    onTap: onItemTapped,
    backgroundColor: const Color.fromARGB(255, 236, 244, 248),
    elevation: 0,
    type: BottomNavigationBarType.fixed,
    unselectedItemColor: const Color(0xff2626ff),
    selectedItemColor: const Color(0xffff4000),
    items: const <BottomNavigationBarItem>[
      BottomNavigationBarItem(
        icon: Icon(Icons.home),
        label: 'Home',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.support_agent),
        label: 'Support',
      ),
      BottomNavigationBarItem(
        icon: Icon(FontAwesomeIcons.wallet),
        label: 'Wallet',
      ),
      BottomNavigationBarItem(
        icon: Icon(FontAwesomeIcons.history),
        label: 'Transactions',
      ),
      BottomNavigationBarItem(
        icon: Icon(FontAwesomeIcons.bars),
        label: 'More',
      ),
    ],
  );
}

Widget AppBarRightBtn() {
  return Row(
    children: [
      IconButton(
        icon: const Icon(
          FontAwesomeIcons.gear,
          color: Colors.white,
        ),
        onPressed: () {
          // do something
        },
      ),
      IconButton(
        icon: const Icon(
          FontAwesomeIcons.circleUser,
          color: Colors.white,
        ),
        onPressed: () {
          // do something
        },
      ),
    ],
  );
}

Widget MainBtns1(
  context,
) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              children: [
                ConstrainedBox(
                  constraints:
                      const BoxConstraints.tightFor(width: 55.0, height: 40.0),
                  child: TextButton(
                    style: TextButton.styleFrom(
                        foregroundColor: Colors.transparent,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(5),
                            topRight: Radius.circular(5),
                            bottomLeft: Radius.circular(5),
                            bottomRight: Radius.circular(5),
                          ),
                        ),
                        elevation: 0.0,
                        backgroundColor: Colors.transparent),
                    onPressed: () {
                      /*Navigator.push(context, MaterialPageRoute(builder: (context)=>AirtimeScreen())); */
                    },
                    child: const Icon(FontAwesomeIcons.mobileScreen,
                        color: Color(0xff2626ff), size: 25.0),
                  ),
                ),
                const Text(
                  'Airtime',
                  style: TextStyle(
                      color: Color.fromARGB(255, 30, 87, 184), fontSize: 12.5),
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                ConstrainedBox(
                  constraints:
                      const BoxConstraints.tightFor(width: 55.0, height: 40.0),
                  child: TextButton(
                    style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(5),
                            topRight: Radius.circular(5),
                            bottomLeft: Radius.circular(5),
                            bottomRight: Radius.circular(5),
                          ),
                        ),
                        elevation: 0.0,
                        backgroundColor: Colors.transparent),
                    onPressed: () {
                      /*Navigator.push(context, MaterialPageRoute(builder: (context)=>VoucherScreen())); */
                    },
                    child: const Icon(FontAwesomeIcons.barcode,
                        color: Color(0xff2626ff), size: 25.0),
                  ),
                ),
                const Text('Vouchers',
                    style: TextStyle(
                        color: Color.fromARGB(255, 30, 87, 184),
                        fontSize: 12.5)),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                ConstrainedBox(
                  constraints:
                      const BoxConstraints.tightFor(width: 55.0, height: 40.0),
                  child: TextButton(
                    style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(5),
                            topRight: Radius.circular(5),
                            bottomLeft: Radius.circular(5),
                            bottomRight: Radius.circular(5),
                          ),
                        ),
                        elevation: 0.0,
                        backgroundColor: Colors.transparent),
                    onPressed: () {
                      /*Navigator.push(context, MaterialPageRoute(builder: (context)=>SharedDataScreen())); */
                    },
                    child: const Icon(FontAwesomeIcons.signal,
                        color: Color(0xff2626ff), size: 25.0),
                  ),
                ),
                const Text('Mobile Data',
                    style: TextStyle(
                        color: Color.fromARGB(255, 30, 87, 184),
                        fontSize: 12.5)),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                ConstrainedBox(
                  constraints:
                      const BoxConstraints.tightFor(width: 55.0, height: 40.0),
                  child: TextButton(
                    style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(5),
                            topRight: Radius.circular(5),
                            bottomLeft: Radius.circular(5),
                            bottomRight: Radius.circular(5),
                          ),
                        ),
                        elevation: 0.0,
                        backgroundColor: Colors.transparent),
                    onPressed: () {
                      /*Navigator.push(context, MaterialPageRoute(builder: (context)=>DataBundleScreen())); */
                    },
                    child: const Icon(FontAwesomeIcons.wifi,
                        color: Color(0xff2626ff), size: 25.0),
                  ),
                ),
                const Text('Data Bundle',
                    style: TextStyle(
                        color: Color.fromARGB(255, 30, 87, 184),
                        fontSize: 12.5)),
              ],
            ),
          ),
        ],
      ),
    ],
  );
}

Widget MoreTexts(String moreText, int iconIndex, int colorr, context) {
  Future userTap() async {
    switch (iconIndex) {
      case 7:
//      return Navigator.push(context, MaterialPageRoute(builder: (context)=>SettingsScreen()));
        break;
      case 8:
        //    return Navigator.push(context, MaterialPageRoute(builder: (context)=>SecurityPage()));
        break;
      case 9:
        //  return Navigator.push(context, MaterialPageRoute(builder: (context)=>AuthPC()));
        break;
      case 10:
        //return downloadFile("http://thebizklub.com/apidocs.pdf", "pdf");
        return generalLink("http://thebizklub.com/apidocs.pdf", context);
        break;
      case 11:
        //return Navigator.push(context, MaterialPageRoute(builder: (context)=>PriceTableScreen()));
        break;
      case 12:
        //return Navigator.push(context, MaterialPageRoute(builder: (context)=>Support()));
        break;
      case 13:
        return Logout.ClearSession(context);
        break;
      case 14:
        //return Navigator.push(context, MaterialPageRoute(builder: (context)=>ReferralScreen()));
        break;
      case 23:
        //return Navigator.push(context, MaterialPageRoute(builder: (context)=>SignupScreen()));
        break;
      default:
        print('Not Found');
    }
  }

  return Container(
    padding: const EdgeInsets.all(5),
    margin: const EdgeInsets.only(left: 10, right: 10, top: 10),
    decoration: const BoxDecoration(
      color: Colors.transparent,
      border: Border(
        bottom: BorderSide(
          color: Color.fromARGB(255, 236, 244, 248),
          width: 1,
        ),
      ),
    ),
    child: TextButton(
        onPressed: () => {userTap()},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 0,
              child: Icon(
                appIcons[iconIndex],
                color: const Color(0xffcccccc),
                size: 19,
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            Expanded(
              child: Text(
                moreText,
                style: TextStyle(
                    color: Color(colorr),
                    fontSize: 18.0,
                    fontWeight: FontWeight.normal),
                textAlign: TextAlign.start,
              ),
            ),
            const Icon(
              FontAwesomeIcons.caretRight,
              color: Color(0xffcccccc),
              size: 19,
            ),
          ],
        )),
  );
}

Widget SupportItems(String titleText, String subText, int iconIndex,
    int iconColor, int colorr, int orRder, int showArrow, context) {
  Future userTap() async {
    switch (orRder) {
      case 0:
        return launchPhoneDialer("+2348033904377");
        break;
      case 1:
        return OpenWhatsApp(
            "+2348033904377",
            "Hello,+could+you+please+assist+me+on+*The+Business+Club*+App?",
            context);
        break;
      case 2:
        return OpenWhatsApp(
            "+2347056665689",
            "Hello,+could+you+please+assist+me+on+*The+Business+Club*+App?",
            context);
        break;
      case 3:
        return OpenTelegram("thebizklubng", context);
        break;
      case 4:
        return OpenMail(
            "info@thebizklub.com", "In-App Support: Please assist", context);
        break;
      default:
        print('Not Found'); //make snackbar
    }
  }

  return Container(
    padding: const EdgeInsets.all(5),
    margin: const EdgeInsets.only(left: 10, right: 10, top: 5),
    decoration: const BoxDecoration(
      color: Colors.transparent,
      border: Border(
        bottom: BorderSide(
          color: Color.fromARGB(255, 236, 244, 248),
          width: 1,
        ),
      ),
    ),
    child: TextButton(
        onPressed: () => {userTap()},
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 0,
              child: Icon(
                appIcons[iconIndex],
                color: Color(iconColor),
                size: 25,
              ),
            ),
            const SizedBox(
              width: 20,
            ),
            Expanded(
              child: Column(
                //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titleText,
                    style: TextStyle(
                        color: Color(colorr),
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold),
                    textAlign: TextAlign.start,
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    subText,
                    style: TextStyle(
                        color: Color(colorr),
                        fontSize: 16.0,
                        fontWeight: FontWeight.normal),
                    textAlign: TextAlign.start,
                  ),
                ],
              ),
            ),
            showArrow == 1
                ? const Icon(
                    FontAwesomeIcons.caretRight,
                    color: Color(0xffcccccc),
                    size: 19,
                  )
                : const SizedBox(
                    width: 0,
                  ),
          ],
        )),
  );
}

Future<void> launchPhoneDialer(String contactNumber) async {
  final Uri phoneUri = Uri(scheme: "tel", path: contactNumber);
  try {
    if (await canLaunch(phoneUri.toString())) {
      await launch(phoneUri.toString());
    }
  } catch (error) {
    throw ("Cannot dial number");
  }
}

class Logout {
  static ClearSession(context) async {
    const storage = FlutterSecureStorage();
    await storage.write(key: "tbkLogMl", value: '');
    await storage.write(key: "tbkLogDur", value: '');
    await storage.write(key: "tbkLogDt", value: '');
    await storage.write(key: "tbkLogDur", value: '');
    await storage.write(key: "tbkAcPin", value: '');
    await storage.write(key: "tbkName", value: '');
    await storage.write(key: "tbkPhone", value: '');
    await storage.write(key: "tbkBzname", value: '');
    await storage.write(key: "tbkLocation", value: '');

    await storage.write(key: "tbkSmSMS", value: '');
    await storage.write(key: "tbkTrxPass", value: '');
    await storage.write(key: "tbkTrxPass", value: '');
    await storage.write(key: "tbkFndTrns", value: '');
    await storage.write(key: "tbkApiPns", value: '');
    await storage.write(key: "tbkPrintP", value: '');
    await storage.write(key: "tbkMsuB", value: '');
    //Navigator.push(context, MaterialPageRoute(builder: (context)=>SigninScreen()));
  }
}

OpenWhatsApp(var staffNumber, var msg, context) async {
  var whatsappURlAndroid = "whatsapp://send?phone=$staffNumber&text=$msg";
  var whatappURLIos = "https://wa.me/$staffNumber?text=${Uri.parse(msg)}";
  if (Platform.isIOS) {
    // for iOS phone only
    if (await canLaunch(whatappURLIos)) {
      await launch(whatappURLIos, forceSafariVC: false);
    } else {
      toastMessage("WhatsApp not installed.", "S");
      //ScaffoldMessenger.of(context).showSnackBar(
      //SnackBar(content: new Text("Whatsapp not installed")));
    }
  } else {
    // android , web
    if (await canLaunch(whatappURLIos)) {
      await launch(whatsappURlAndroid);
    } else {
      toastMessage("WhatsApp is not installed on this device", "S");
    }
  }
}

OpenMail(var mailAddress, var subject, context) async {
  var mailApp = "mailto:$mailAddress?subject=${(subject)}&body=";
  if (Platform.isIOS) {
    // for iOS phone only
    if (await canLaunch(mailApp)) {
      await launch(mailApp, forceSafariVC: false);
    } else {
      toastMessage("Mailing app not installed", "S");
    }
  } else {
    // android , web
    if (await canLaunch("http://thebizklub.com")) {
      await launch(mailApp);
    } else {
      toastMessage("Mailing app not installed", "S");
    }
  }
}

OpenTelegram(var staffNumber, context) async {
  var uzname = staffNumber;
  var url = "https://t.me/" + uzname;
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    toastMessage("Telegram not installed on this device", "S");
  }
}

generalLink(var url, context) async {
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    toastMessage("Needed application not installed on this device", "S");
  }
}

popToast(String message, var lent) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: lent == 'L' ? Toast.LENGTH_LONG : Toast.LENGTH_SHORT,
      gravity: ToastGravity.SNACKBAR,
      timeInSecForIosWeb: 1,
      //backgroundColor: Colors.pink,
      textColor: Colors.white,
      fontSize: 16.0);
}

toastMessage(var message, [var lent = 'S']) {
  Fluttertoast.showToast(
      msg: message,
      toastLength: lent == 'L' ? Toast.LENGTH_LONG : Toast.LENGTH_SHORT,
      gravity: ToastGravity.SNACKBAR,
      timeInSecForIosWeb: 1,
      backgroundColor: ColorConst.lightBackground,
      textColor: Colors.white,
      fontSize: 16.0);
}

class changeAccPin {
  changeAccPin(context) {
    final userPinHolder = TextEditingController();
    showModalBottomSheet(
        context: context,
        builder: (context) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              //ListTile(
              Container(
                padding: const EdgeInsets.all(15),
                child: showInputField(
                    'Account pin (4 digits)', userPinHolder, '', 1, 3),
              ),
              //),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text('Photo'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.music_note),
                title: const Text('Music'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.videocam),
                title: const Text('Video'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.share),
                title: const Text('Share'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          );
        });
  }
}

navigatetohome(context, String page) async {
  const storage = FlutterSecureStorage();
  var sessionNum = await storage.read(key: "fxbdLogMl");
  final sessionName = await storage.read(key: "fxbdLogNm");
  //final sessionDate = await storage.read(key: "tbkLogDt");
  // final DateTime thisDate = DateTime.now(); //int daysSince = 0;
  await Future.delayed(const Duration(milliseconds: 1100), () {});
  if (sessionNum.toString().isEmpty || sessionNum == null) {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => const SliderScreen()));
  } else {
    //Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SigninScreen()));
  }
}

class veriJson {
  XFile? frontimg;
  XFile? idcardimg;
  String phone = '';
  String issuecountry = '';
  String idnumber = '';

  veriJson(this.frontimg, this.idcardimg, this.idnumber, this.issuecountry,
      this.phone);

  Map toJson() => {
        'frontimg': frontimg,
        'idcardimg': idcardimg,
        'phone': phone,
        'issuecountry': issuecountry,
        'idnumber': idnumber,
      };
}
