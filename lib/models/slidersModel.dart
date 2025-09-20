import 'package:mahgoubpos/shared/components/constant.dart';

class slidersModel {
 late String title;
 late String image;
 late String discription;

 slidersModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    image = json['image'];
    discription = json['discription'];

  }




}

