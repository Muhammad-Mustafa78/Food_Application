import 'package:flutter/material.dart';
import 'package:food_application/model/burger_model.dart';
import 'package:food_application/model/category_model.dart';
import 'package:food_application/model/chineese_model.dart';
import 'package:food_application/model/pizza_model.dart';
import 'package:food_application/model/tacos_model.dart';
import 'package:food_application/pages/details_page.dart';
import 'package:food_application/services/Widget_support.dart';
import 'package:food_application/services/burger_data.dart';
import 'package:food_application/services/category_data.dart';
import 'package:food_application/services/cheesies_data.dart';
import 'package:food_application/services/pizza_data.dart';
import 'package:food_application/services/tacos_data.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
List<CategoryModel> categories=[];
List<BurgerModel> burger=[];
List<ChineeseModel> Cheesies=[];
List<TacosModel> tacos=[];

List<PizzaModel> pizza=[];
 String tract="0";

@override
  void initState() {
   categories=getCategories();
   pizza= getPizza();
   burger= getBurger();
   Cheesies=getCheesies();
   tacos=getTacos();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(left: 20.0,top: 40.0),
        child: Column(
          children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset("images/logo.png",height: 50,width: 110,fit: BoxFit.cover,),
              Text("Order your own Favourite food", style: AppWidget.SimpleTextFeildStyle(),)
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
             
                  child:      Image.asset("images/boy.jpg",height: 60,width: 60, fit: BoxFit.cover,)
            ),
          )
        ],),
        SizedBox(height: 30.0,),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.only(left: 10.0),
                margin: EdgeInsets.only(right: 20.0,),
                decoration: BoxDecoration(color: Color(0xFFececf8),borderRadius: BorderRadius.circular(10)),
                child: TextField(
                  decoration: InputDecoration(border: InputBorder.none, hintText: "Search food items....."),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 10.0),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(color: Color(0xffef2b39),borderRadius: BorderRadius.circular(10)),
              child: Icon(Icons.search, color: Colors.white,size: 30.0,),
            )
          ],
        ),
        SizedBox(height: 20.0,),
        Container(
          height: 70,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context,index){
            return CategoryTile(
              categories[index].name, categories[index].image, index.toString()
            );
          }),
        ),
        SizedBox(height: 10.0,),
     tract=="0"?    Expanded(
           child: Container(
            margin: EdgeInsets.only(right: 10.0),
             child: GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,childAspectRatio: 0.69,
                mainAxisSpacing: 20.0,crossAxisSpacing: 15.0),
              itemCount: pizza.length,
               itemBuilder:(context,index){
                return FoodTile(pizza[index].name!, pizza[index].image!, pizza[index].price!);
              } ,),
           ),
         ):tract=="1"? Expanded(
           child: Container(
            margin: EdgeInsets.only(right: 10.0),
             child: GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,childAspectRatio: 0.69,
                mainAxisSpacing: 20.0,crossAxisSpacing: 15.0),
              itemCount: burger.length,
               itemBuilder:(context,index){
                return FoodTile(burger[index].name!, burger[index].image!, burger[index].price!);
              } ,),
           ),
         ):tract=="2"? Expanded(
           child: Container(
            margin: EdgeInsets.only(right: 10.0),
             child: GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,childAspectRatio: 0.69,
                mainAxisSpacing: 20.0,crossAxisSpacing: 15.0),
              itemCount: Cheesies.length,
               itemBuilder:(context,index){
                return FoodTile(Cheesies[index].name!, Cheesies[index].image!, Cheesies[index].price!);
              } ,),
           ),
         ):tract=="3"? Expanded(
           child: Container(
            margin: EdgeInsets.only(right: 10.0),
             child: GridView.builder(
              padding: EdgeInsets.zero,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,childAspectRatio: 0.69,
                mainAxisSpacing: 20.0,crossAxisSpacing: 15.0),
              itemCount: Cheesies.length,
               itemBuilder:(context,index){
                return FoodTile(tacos[index].name!, tacos[index].image!, tacos[index].price!);
              } ,),
           ),
         ):Container()
        
      ],),),
    );
  }

 Widget FoodTile(String name,String image,String price){
  return Container(
    margin: EdgeInsets.only(right: 20.0),
    padding: EdgeInsets.only(left: 10.0,top: 10.0),
    decoration: BoxDecoration(border: Border.all(color: Colors.black38),borderRadius: BorderRadius.circular(20)),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
            
              Center(child: Image.asset(image,height: 150,width: 150,fit: BoxFit.contain,)),
            Text(name,style:AppWidget.boldTextFeildStyle(),),
            Text("\$"+price,style: AppWidget.priceTextFeildStyle(),),
            Spacer(),
 Row(
  mainAxisAlignment: MainAxisAlignment.end,
   children: [
     GestureDetector(
      onTap: (){
        Navigator.push(context,MaterialPageRoute(builder:  (context)=> DetailsPage(image:image, name:name,price:price)));
      },
       child: Container(
        height: 50,
        width: 80,
        decoration: BoxDecoration(
          color:  Color(0xffef2b39),
          borderRadius: BorderRadius.only(topLeft: Radius.circular(30),bottomRight: Radius.circular(20))
        ),
        child: Icon(Icons.arrow_forward,color: Colors.white,size: 30.0,),
       ),
     ),
   ],
 )
      ],
    ),
  );
 }

  Widget CategoryTile(String name , String image, String categoryindex){
 return GestureDetector(
      onTap: () {
     tract =   categoryindex.toString();
     setState(() {
       
     });
      },
      child: tract==categoryindex? Container(
           margin: EdgeInsets.only(right: 20.0,bottom: 10.0),
        child: Material(
          elevation: 3.0,
          borderRadius: BorderRadius.circular(30),
          child: Container(
            padding: EdgeInsets.only(left: 20.0, right: 20.0),
            decoration: BoxDecoration(color: Color(0xffef2b39), borderRadius: BorderRadius.circular(
              30
            )),
            child: Row(children: [
          Image.asset(image,height: 40,width: 40, fit: BoxFit.cover,),
          SizedBox(width: 10.0,),
          Text(
              name,
            style: AppWidget.whiteTextFeildStyle(),
            
            )
            ],),
          ),
        ),
      ):Container(
        padding: EdgeInsets.only(left: 20.0,right: 20.0),
        margin: EdgeInsets.only(right: 20.0,bottom: 10.0),
        decoration: BoxDecoration(color: Color(0xFFececf8),borderRadius: BorderRadius.circular(30)),
        child: Row(children: [
           Image.asset(image,height: 40,width: 40, fit: BoxFit.cover,),
      SizedBox(width: 10.0,),
      Text(
        name,
        style: AppWidget.SimpleTextFeildStyle(),
        
        )
        ],),
      )
    );
  }
}

