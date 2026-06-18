import 'package:chatapp/screens/home_screen.dart';
import 'package:chatapp/screens/login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
               // 1st logic of splash screen........................
  final auth = FirebaseAuth.instance;
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3)).then((value){

      if(auth.currentUser == null){

        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context){
          return LoginScreen();
        }));
      }else{

        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context){
          return HomeScreen();
        }));
      }

    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Center(
        child: Image.asset('assets/images/logo.jpg'),
      ),
    );
  }
}
