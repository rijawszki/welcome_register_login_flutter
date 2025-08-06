import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

Future<void> Register({
  required String Username,
  required String Email,
  required String Password,
  required String Confirmpass,
  required  BuildContext context
}) async {
  try{
  await FirebaseAuth.instance.createUserWithEmailAndPassword(
    email: Email,
    password: Password,
  );
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("resgistration succesfull")));
  }
  catch(e){
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}
Future<void>Login({
  required String Email,
  required String Password,
  required BuildContext context
})async{
  try{
    await FirebaseAuth.instance.signInWithEmailAndPassword(email: Email, password: Password);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login Successfull")));
  }
  catch(e){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}
Future<void>resetemail({
  required String Email,
  required BuildContext context,
})async{
  try{
    await FirebaseAuth.instance.sendPasswordResetEmail(email: Email);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("check your mailbox")));
  }catch(e){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
  }

}