import 'package:food_application/model/chineese_model.dart';

List<ChineeseModel> getCheesies(){
List<ChineeseModel> Cheesies=[];
ChineeseModel chineeseModel  = new ChineeseModel();

chineeseModel.name="Cheese Cheesnies";
chineeseModel.image="images/chinese.png";
chineeseModel.price="50";
Cheesies.add(chineeseModel);
chineeseModel = new ChineeseModel();

chineeseModel.name="Hot chinese";
chineeseModel.image="images/chinese.png";
chineeseModel.price="50";
Cheesies.add(chineeseModel);
chineeseModel = new ChineeseModel();


chineeseModel.name="noddles chinese";
chineeseModel.image="images/chinese.png";
chineeseModel.price="50";
Cheesies.add(chineeseModel);
chineeseModel = new ChineeseModel();

chineeseModel.name="air chinese";
chineeseModel.image="images/chinese.png";
chineeseModel.price="50";
Cheesies.add(chineeseModel);
chineeseModel = new ChineeseModel();
return Cheesies;
}