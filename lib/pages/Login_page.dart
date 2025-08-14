import 'package:flutter/material.dart';
import 'package:food_application/pages/signup.dart';
import 'package:food_application/services/Widget_support.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
          body: Container(
            child: Stack(
              children: [
              Container(
                height: MediaQuery.of(context).size.height/2.5,
                padding: EdgeInsets.only(top: 30.0),
                width:MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Color(0xffffefbf),
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(40),bottomRight: Radius.circular(40)),
                  
                ),
                child: Column(
                  children: [
                    Image.asset("images/pan.png",height:180, fit: BoxFit.contain,width: 240,),
                        Image.asset("images/logo.png",width: 150,height: 50, fit: BoxFit.cover,)
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: MediaQuery.of(context).size.height/3.2,left: 20.0,right: 20.0),
                child: Material(
                  elevation: 3.0,
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding: EdgeInsets.only(left: 20.0,right: 20.0),
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(20)),
                    height: MediaQuery.of(context).size.height/1.65,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                      SizedBox(height: 20.0,),
                      Center(child: Text("Login",style: AppWidget.headlineTextFeildStyle(),)),
                      SizedBox(height: 10.0,),
                      Text("E-mail",style: AppWidget.SignUpTextFeildStyle(),),
                      SizedBox(height: 5.0,),
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFececf8),
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,hintText: "Enter E-mail",prefixIcon: Icon(Icons.mail_outlined)
                        ),
                      ),),
                      SizedBox(height: 20.0,),
                       Text("Password",style: AppWidget.SignUpTextFeildStyle(),),
                      SizedBox(height: 5.0,),

                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xFFececf8),
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,hintText: "Enter Password",prefixIcon: Icon(Icons.password_outlined)
                        ),
                      ),),
                      SizedBox(height: 10.0,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text("Forget Password",style: AppWidget.SimpleTextFeildStyle(),)
                        ],
                      ),
                      SizedBox(height: 40.0,),
                      Center(
                        child: Container(
                          width: 200,
                          height: 60,
                          decoration: BoxDecoration(color: Color(0xffef2b39),borderRadius: BorderRadius.circular(30)),
                          child: Center(child: Text("LogIn", style: AppWidget.boldWhiteTextFeildStyle(),)),
                          ),
                      ),
                      SizedBox(height: 30.0,), 
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                        Text("Don't have account",style: AppWidget.SimpleTextFeildStyle(),),
                        SizedBox(width: 10.0,),
                        GestureDetector(
                          onTap: (){
                            Navigator.push(context,MaterialPageRoute(builder: (context)=>Signup()));
                          },
                          child: Text("SignUp",style: AppWidget.boldTextFeildStyle(),))
                      ],)
                      
                    ],
                    
                    ),
                  ),
                  
                ),
              )
            ],),
          ),
    );
  }
}