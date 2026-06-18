import 'package:chatapp/screens/home_screen.dart';
import 'package:chatapp/screens/register_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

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
                      Text('Login here', style: Theme.of(context).textTheme.displaySmall,),
                      SizedBox(height: 5,),
                      Text('Please enter email and password to get started.'),
                      SizedBox(height: 30,),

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
                          logIn();
                        }

                        emailController.clear();
                        passwordController.clear();

                      }, child: Text('Login', style: TextStyle(fontSize: 17),),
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
                return RegisterScreen();
              }));
            }, child: Text("Don't have an account? Register now!"),
              style: OutlinedButton.styleFrom(
                foregroundColor:  const Color(0xFF334155),
              )
            ),
          ],
        ),

      ),
    );
  }
                   // logIn function.................called in login button....
   logIn()async{
    try{
      await auth.signInWithEmailAndPassword(email: emailController.text, password: passwordController.text);
      setState(() {
        loading = false;
      });
      // Navigate to Home Screen.......
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context){
         return HomeScreen();
      }));

    }on FirebaseAuthException catch(e){
      setState(() {
        loading = false;
      });
       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
           content: Text(e.message?? '')));
    }
  }
}
