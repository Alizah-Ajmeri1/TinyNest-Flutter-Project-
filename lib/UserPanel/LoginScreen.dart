import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:miniproject/AdminPanel/Home.dart';
import 'package:miniproject/Controllers/GetUserDataController.dart';
import 'package:miniproject/Controllers/LoginController.dart';
import 'package:miniproject/UserPanel/ForgetPassword.dart';
import 'package:miniproject/UserPanel/HomeScreen.dart';
import 'package:miniproject/UserPanel/SignUpScreen.dart';

class LoginScreen extends StatefulWidget {

  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formkey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  LoginController loginController = Get.put(LoginController());
  GetUserDataController getUserDataController = Get.put(
    GetUserDataController(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(left: 16.0, right: 16.0, top: 20.0),
        child: Form(
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome Back!",
                style: TextStyle(
                  color:Color.fromARGB(255, 243, 92, 130),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Welcome back! Log in to continue your baby shopping journey.",
                  style: TextStyle(
                  color: Color(0XFFACA9A7),
                  fontSize: 14,
                  ),
                ),
                SizedBox(height: 30,),
                TextFormField(
                  controller: email,
                  decoration: InputDecoration(
                    label: Text(
                      "Enter your Email",
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color.fromARGB(255, 243, 92, 130)),
                    ),
                    prefixIcon: Icon(Icons.email),
                  ),
                  validator: (value) {
                    if(value == null || value.isEmpty){
                      return "Please Enter Your Email";
                    }
                    else if(!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)){
                      return "Invalid Email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 15),
                Container(
                  child: Obx(()=>
                  TextFormField(
                    obscureText: !loginController.isVisible.value,
                    controller: password,
                    decoration: InputDecoration(
                      label: Text(
                        "Enter your Password",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black),
                        borderRadius: BorderRadius.all(Radius.circular(16)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Color.fromARGB(255, 243, 92, 130)),
                      ),
                      prefixIcon: Icon(Icons.lock),
                      suffix:GestureDetector(
                        onTap: () {
                          loginController.isVisible.toggle();
                        },
                        child: loginController.isVisible.value? Icon(Icons.visibility) : Icon(Icons.visibility_off),
                      ),
                    ),
                    validator: (value) {
                      if(value == null || value.isEmpty){
                        return "Please Enter Your Password";
                      }
                      else if(value.length < 8){
                        return "Password must contain atleast 8 characters";
                      }
                      return null;
                    },
                  ),
                  ),
                ),
                TextButton(
                  onPressed: (){
                    Get.to(ForgetPassword());
                  },
                   child: Text(
                    "Forget Your Password?",
                    style: TextStyle(color: Color.fromARGB(255, 243, 92, 130),
                    fontSize: 12,),
                    textAlign: TextAlign.left,
                   ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async{
                        if(_formkey.currentState!.validate()){
                          String uemail = email.text.trim();
                          String upass = password.text.trim();
                          UserCredential? userCredential = await loginController.LoginMethod(uemail, upass);
                           var uData = await getUserDataController.getUserData(
                            userCredential!.user!.uid,
                          );
                          if(userCredential != null){
                           
                            if(userCredential.user!.emailVerified){
                              if(uData[0]["isAdmin"] == true){
                                Get.snackbar(
                            "Success",
                             "Admin Login Successfully",
                             snackPosition: SnackPosition.BOTTOM,
                             backgroundColor:  Color.fromARGB(255, 243, 92, 130),
                             colorText: Colors.white
                            );
                            Get.offAll(AdminHome());
                              }
                              else{
                                Get.snackbar(
                            "Success",
                             "User Login Successfully",
                             snackPosition: SnackPosition.BOTTOM,
                             backgroundColor:  Color.fromARGB(255, 243, 92, 130),
                             colorText: Colors.white
                            );
                            Get.offAll(HomeScreen());
                              }
                            }
                            else{
                              Get.snackbar(
                            "Error",
                             "Email not verified",
                             snackPosition: SnackPosition.BOTTOM,
                             backgroundColor: Colors.red,
                             colorText: Colors.white
                            );
                            }
                          }
                          
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:  Color.fromARGB(255, 243, 92, 130),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                       child: Text(
                        "Login",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        ),
                  ),
                  SizedBox(height:10),
                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          thickness: 1,
                        )
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Text("Or",
                        style: TextStyle(color: Color(0XFFACA9A7)),
                        ),
                      ),
                       Expanded(
                        child: Divider(
                          thickness: 1,
                        )
                      ),
                    ],
                  ),
                  SizedBox(height:10),
                   Container(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: (){
                       Navigator.pushReplacement(context, 
                       MaterialPageRoute(builder: (context){
                        return LoginScreen();
                       }
                       ),
                       );
                      },
                      style: ElevatedButton.styleFrom(
                        side: BorderSide(color: Color.fromARGB(255, 243, 92, 130)),
                        foregroundColor: Color.fromARGB(255, 243, 92, 130),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                       child: Text(
                        "Login with Google",
                        style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        ),
                  ), 
                  SizedBox(height: 20,),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account?",
                        style: TextStyle(color: Colors.black, fontSize: 14),
                        children: [
                          TextSpan(
                            recognizer: TapGestureRecognizer()
                            ..onTap = (){
                              Get.to((SignUpScreen()));
                            },
                            text: "Register",
                            style: TextStyle(color: Color.fromARGB(255, 243, 92, 130), fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ]
                      ),
                      ),
                  ),
            ],
          )
          ),
      ),
    );
  }
}