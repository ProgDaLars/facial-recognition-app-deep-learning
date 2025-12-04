import 'package:flutter/material.dart';
import 'package:rguthesis/utils.dart';

// ignore: use_key_in_widget_constructors
class SplashScreen extends StatefulWidget {
  //const SplashScreen({required Key key}) : super(key: key);
//857964021
  @override
  // ignore: library_private_types_in_public_api
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    navigatetohome(context, 'dash');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            /*Container(
            //height: double.infinity,
            width: double.infinity,
            child: FittedBox(child: new Image.asset('assets/images/appbg.png'),
            fit: BoxFit.cover),
            ),*/
            Container(
              height: 150,
              width: 250,
              color: Colors.transparent,
              child: Column(
                children: [
                  Image.asset('assets/images/rgulogo.jpg'),
                  SizedBox(
                    height: 2,
                  ),
                  Text(
                    "2213091 - Famous Salami",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: ColorConst.lightBackground,
                        fontSize: 17),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
