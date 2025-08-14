import 'package:food_application/model/burger_model.dart';

List<BurgerModel> getBurger(){
List<BurgerModel> burger=[];
BurgerModel burgerModel  = new BurgerModel();

burgerModel.name="Cheese Burger";
burgerModel.image="images/burger1.png";
burgerModel.price="50";
burger.add(burgerModel);
burgerModel = new BurgerModel();

burgerModel.name="Veggie pizza";
burgerModel.image="images/burger2.png";
burgerModel.price="80";
burger.add(burgerModel);
burgerModel = new BurgerModel();

burgerModel.name="Marherite pizza";
burgerModel.image="images/burger1.png";
burgerModel.price="80";
burger.add(burgerModel);
burgerModel = new BurgerModel();

burgerModel.name="Marherite pizza";
burgerModel.image="images/burger2.png";
burgerModel.price="80";
burger.add(burgerModel);
burgerModel = new BurgerModel();
return burger;
}