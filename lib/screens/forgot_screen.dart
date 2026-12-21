import 'package:flutter/material.dart';
import 'package:payflow/screens/login_screen.dart';
import 'package:payflow/screens/welcome_screen.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});
  @override
  State<ForgotScreen> createState() => _ForgotScreen();
}

class _ForgotScreen extends State<ForgotScreen> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF080D2B), Color(0xFF0B1035), Color(0xFF080B26)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: "Pay",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                          children: [
                            TextSpan(
                              text: "Flow",
                              style: TextStyle(
                                color: Color(0xFFA78BFA),
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back_rounded,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),

                  Center(
                    child: Container(
                      width: 130,
                      height: 130,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(70),
                        color: Colors.deepPurple,
                      ),
                      child: Icon(
                        Icons.email_outlined,
                        color: Colors.blue,
                        size: 50,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  Center(
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),
                  Center(
                    child: Text(
                      "Don't worry! Enter your registered email address and we'll send you a link to reset your password",
                      style: TextStyle(color: Colors.grey, fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                  ),

                  SizedBox(height: 24),
                  Text(
                    "Email Address",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),

                  SizedBox(height: 20),
                  TextFormField(
                    decoration: InputDecoration(
                        
                      prefixIcon: Icon(Icons.email_outlined,
                      color: Colors.white,
                      ),

                      labelText: "Enter your email address",
                      labelStyle:
                       TextStyle(
                       color: Colors.white),

                       border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                       ),
                    ),
                  ),

                  SizedBox(height:20),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child:ElevatedButton(onPressed:(){},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                    ),
                     child: Text(
                      "Send Reset Link",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize:20,
                        fontWeight: FontWeight.bold,
                      ),
                     ),
                     ),
                  ),

                  SizedBox(height:20),

                  Center(
                    child: TextButton(onPressed: (){
                      Navigator.pop(
                        context, MaterialPageRoute(
                          builder: (context) => LoginScreen(),
                          ),
                          );
                    },
                     child:Text(
                      "← Back to Login",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize:20,
                        
                      ),
                     ),
                     ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
