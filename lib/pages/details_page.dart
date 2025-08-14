import 'package:flutter/material.dart';
import 'package:food_application/services/Widget_support.dart';

// ignore: must_be_immutable
class DetailsPage extends StatefulWidget {
  String image;
  String name;
  String price;
  DetailsPage({required this.image, required this.name,  required this.price, });
  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  int quantity=1, totalprice=0;
  @override
  void initState() {
    
    totalprice=int.parse(widget.price);
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      
      Container(
        margin: EdgeInsets.only(top: 40.0,left: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Container(
            
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(color:  Color(0xffef2b39),
            
            borderRadius: BorderRadius.circular(
              30
            )),
            child: Icon(Icons.arrow_back,size: 30.0,color: Colors.white,)),
        ),
        SizedBox(height: 10.0,),
        Center(child: Image.asset(widget.image,height: MediaQuery.of(context).size.height/3,fit: BoxFit.contain,)),
        SizedBox(height: 20.0,),
        Text(widget.name, style: AppWidget.headlineTextFeildStyle(),),
        Text("\$"+widget.price,style: AppWidget.priceTextFeildStyle(),),
        SizedBox(height: 30.0,),
        Padding(
          padding: const EdgeInsets.only(right: 10.0),
          child: Text("Pizza is one of the most popular and loved foods around the world. It’s made with a round, flat base of dough topped with tomato sauce, cheese, and a variety of delicious toppings like vegetables, chicken, or pepperoni. Pizza can be baked in different styles such as thin crust, deep dish, or stuffed crust. ",style: AppWidget.SimpleTextFeildStyle(),),
        ),
        SizedBox(height: 30.0,),
        Text("Quantity",style: AppWidget.SimpleTextFeildStyle(),),
        SizedBox(height: 10.0,),
        Row(
          children: [
            GestureDetector(
              onTap: (){
             quantity=quantity+1;
             totalprice=totalprice+int.parse(widget.price);
             setState(() {
               
             });
            },
              child: Material(
                elevation: 3.0,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Color(0xffef2b39),borderRadius: BorderRadius.circular(10)),
                    child: Icon(Icons.add, color: Colors.white,),),
              ),
            ),
            SizedBox(width: 10.0,),
            Text(quantity.toString(),style: AppWidget.headlineTextFeildStyle(),),
            SizedBox(width: 20.0,),
            GestureDetector(
              onTap: (){
              
                 quantity=quantity-1;
             totalprice=totalprice-int.parse(widget.price);
             setState(() {
               
             });
                
              },
              child: Material(
                elevation: 3.0,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Color(0xffef2b39),borderRadius: BorderRadius.circular(10)),
                    child: IconButton(onPressed: (){}, icon: Icon(Icons.remove,color: Colors.white),),),
              ),
            ),
          ],
        ),
        SizedBox(height: 40.0,),
        Row(children: [
              Material(
              elevation: 3.0,
              borderRadius: BorderRadius.circular(20),
               child: Container(
                         height: 60,
                         width: 120,
                         decoration: BoxDecoration(color:  Color(0xffef2b39),borderRadius: BorderRadius.circular(20)),
                         child: Center(child: Text("\$"+totalprice.toString(),style: AppWidget.boldWhiteTextFeildStyle(),)),
                       ),
             ),
           
           SizedBox(width: 30.0,),
             Material(
            elevation: 3.0,
            borderRadius: BorderRadius.circular(20),
             child: Container(
                       height: 70,
                       width: 200,
                       decoration: BoxDecoration(color: Colors.black,borderRadius: BorderRadius.circular(20)),
                       child: Center(child: Text("ORDER NOW",style: AppWidget.whiteTextFeildStyle(),)),
                     ),
           )
           ],)
        ],),),
    );
  }
}