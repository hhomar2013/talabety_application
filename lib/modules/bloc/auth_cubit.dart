import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/modules/bloc/auth_state.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/home/widgets/my_app.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';
import 'package:mahgoubpos/shared/network/online/dio_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';

import '../../layouts/app_screen.dart';

class AuthCubit extends Cubit<AuthState>{
  AuthCubit() : super(AuthInitialState());

  static AuthCubit get(context) => BlocProvider.of(context);

  int? userId;
  Future<void> Login(String email,String password ,BuildContext context) async {
    emit(AuthLoadingState());
    // print("email :$email");
    // print("Password : $password");
    final response = DioHelper.postData(
        url: "/customer/login",
        data: {
          "email" : email,
          "password" : password,
        },
    
    ).then((value) {
      emit(AuthSuccessState());
      final check = value.data['token'];
      token = value.data['token'];
        userId = value.data['customer']['id'];
        print("UserId : ${userId}");
        CacheHelper.saveData(key: "token", value: token);
        CacheHelper.saveInt(key: "userId", value: userId!);
        // Navigator.pushAndRemoveUntil(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => BlocProvider<AppCubit>(
        //       create: (context) => AppCubit(),
        //       child: AppScreen(),
        //     ),
        //   ),
        //   (route) => false,
        // );



      // Navigator.pushAndRemoveUntil(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) => const myAppScreen(), // خد الـ AppCubit الجاهز من MultiBlocProvider
      //   ),
      //       (route) => false,
      // );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const myAppScreen(), // استخدم الموجود
        ),
            (route) => false,
      );
    },
    ).catchError((onError) {
      print("Auth Error : ${onError.toString()}");
      emit(AuthErrorState(onError.toString()));
      toastification.show(
        context: context,
        title: Text("خطأ في تسجيل الدخول"),
        autoCloseDuration: const Duration(seconds: 5),
        icon: Icon(Icons.close ,color: Colors.red,)
      );
    });

  }// login API

  IconData suffix = Icons.visibility_off_outlined;
  bool isPassword = true;

  void changePasswordVisibility(){
    isPassword = !isPassword;
    suffix = isPassword ? Icons.visibility_outlined : Icons.visibility_off_outlined;
    emit(ChangePasswordVisibilityState());
  }
}