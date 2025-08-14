
import 'package:food_application/model/tacos_model.dart';

List<TacosModel> getTacos(){
List<TacosModel> tacos=[];
TacosModel tacosModel  = new TacosModel();

tacosModel.name="Cheese Burger";
tacosModel.image="images/tacos.png";
tacosModel.price="50";
tacos.add(tacosModel);
tacosModel = new TacosModel();

tacosModel.name="Veggie pizza";
tacosModel.image="images/tacos.png";
tacosModel.price="80";
tacos.add(tacosModel);
tacosModel = new TacosModel();

tacosModel.name="Veggie pizza";
tacosModel.image="images/tacos.png";
tacosModel.price="80";
tacos.add(tacosModel);
tacosModel = new TacosModel();

tacosModel.name="Veggie pizza";
tacosModel.image="images/tacos.png";
tacosModel.price="80";
tacos.add(tacosModel);
tacosModel = new TacosModel();
return tacos;
}