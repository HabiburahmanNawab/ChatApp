import 'package:chatapp/models/custom_user.dart';
import 'package:chatapp/screens/home_screen.dart';
import 'package:chatapp/screens/login_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  var fullNameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  var auth = FirebaseAuth.instance;
  var loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
          padding: EdgeInsets.all(15.0),
        child: Column(
          children: [
            Expanded(
                child: Form(
                  key: formKey,
                  child: ListView(
                    children: [
                      SizedBox(height: 100,),
                      Text('Register here', style: Theme.of(context).textTheme.displaySmall,),
                      SizedBox(height: 5,),
                      Text('Please enter your Name, Email and Password to get started.'),
                      SizedBox(height: 30,),

                      TextFormField(
                        controller: fullNameController,
                        decoration: InputDecoration(
                            hintText: 'Full Name',
                            labelText: 'Enter your Full Name',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            )
                        ),

                        validator: (value){
                          if(value!.isEmpty){
                            return 'Please enter your Full Name !';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15,),
                      TextFormField(
                        controller: emailController,
                        decoration: InputDecoration(
                          hintText: 'Email',
                          labelText: 'Enter your email',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          )
                        ),

                        validator: (value){
                          if(value!.isEmpty){
                            return 'Please enter your email !';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15,),

                      TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Password',
                            labelText: 'Enter your password',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            )
                        ),

                        validator: (value){
                          if(value!.isEmpty){
                            return 'Please enter your password !';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 30,),

                      loading? Center(child: CircularProgressIndicator(),):
                      ElevatedButton(onPressed: (){
                        if(formKey.currentState!.validate()){
                          setState(() {
                            loading = true;
                          });
                          Register();
                        }


                      }, child: Text('Register', style: TextStyle(fontSize: 17),),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF334155),
                        foregroundColor: Colors.white,
                      )
                      ),


                    ],
                  ),
                ),
            ),
              OutlinedButton(onPressed: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context){
                  return LoginScreen();
                }));
              }, child: Text('Already have an account? Login now!'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF334155),
              )
              ),
          ],
        ),

      ),
    );
  }
                   // logIn function.................called in login button....
   Register()async{
                // Database Reference....
    final db = FirebaseFirestore.instance.collection('users');
                //.......................
    try{
               // creating user which give result and user id...........
     final result = await auth.createUserWithEmailAndPassword(email: emailController.text, password: passwordController.text);
               //....................

         // object of CustomUser class which want some parameter.....
     CustomUser user = CustomUser(
       id: result.user!.uid,
       name: fullNameController.text,
       email: emailController.text,
       createdAt: DateTime.now(),

     );
          //........................

       // Store user at firestore...................
       await db.doc(result.user!.uid).set(user.toMap());
       //......................................

     setState(() {
        loading = false;
      });
      // Navigate to Home Screen.......
      Navigator.of(context).pop();

    }on FirebaseAuthException catch(e){
      setState(() {
        loading = false;
      });
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
           content: Text(e.message?? '')));
    }
  }
}
