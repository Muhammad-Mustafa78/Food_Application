import 'package:flutter/material.dart';
import 'package:food_application/pages/Order.dart';
import 'package:food_application/pages/Profile.dart';
import 'package:food_application/pages/Wallet.dart';
import 'package:food_application/pages/home.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
 late List<Widget> pages;

 late Home HomePage;
 late Order order;
 late wallet Wallet;
 late Profile profile; 

 int currentTabIndex = 0;
  @override
  void initState() {
    HomePage = Home();
    order = Order();
    Wallet = wallet();
    profile = Profile();

    pages=[HomePage,order,Wallet,profile];
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
     return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 70, 
        backgroundColor: Colors.white,
        color: Colors.black,
        animationDuration: Duration(milliseconds: 500),
        onTap: (int index){
          setState(() {
            currentTabIndex = index;
          });
        },
        
        items: [
          Icon(
            Icons.home,
            color: Colors.white,
            size: 30.0,

          ),
          Icon(Icons.shopping_bag,color: Colors.white,size: 30.0,),
          Icon(Icons.wallet,color: Colors.white,size: 30.0,),
          Icon(Icons.person,color: Colors.white,size: 30.0,)
        ],
        
      ),
      body: pages[currentTabIndex],
     );
  }
 }
