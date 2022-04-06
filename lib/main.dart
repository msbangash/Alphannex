// Initial Commit, code copied from Roman GDG's Workshop
// https://romanejaquez.github.io/flutter-festival-codelab-cr1/#20
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:alphannex/module/home/list_universities.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(MaterialApp(
    title: 'Guideology IO',
    home: SplashScreen(),
  ));
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(
        Duration(
          seconds: 3,
        ), () {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => ListUniversitiesScreen()));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'assets/G-logos_transparent.png',
          width: 280,
        ),
      ),
    );
  }
}
