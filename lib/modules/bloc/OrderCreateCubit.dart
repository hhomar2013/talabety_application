import 'dart:ffi';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/models/cheefCartModel.dart';
import 'package:mahgoubpos/modules/Carts/cheefCart/order_create_screen.dart';
import 'package:mahgoubpos/modules/bloc/OrderCreateState.dart';
import 'package:mahgoubpos/shared/network/online/dio_helper.dart';

class OrderCreateCubit extends Cubit<OrderCreateState>{
  OrderCreateCubit() : super(initialOrderCreateState());

  static OrderCreateCubit get(context) => BlocProvider.of(context);

  List<CheefCartModel> CartItems = [];

  Future<void> CreateOrder()async {

  }

}