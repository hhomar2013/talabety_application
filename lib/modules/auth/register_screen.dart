import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../layouts/app_screen.dart';
import '../../shared/components/constant.dart';
import '../../shared/components/customInputText.dart';
import '../../shared/util/size_config.dart';
import '../bloc/auth_cubit.dart';
import '../bloc/auth_state.dart';
import '../bloc/cubit.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        var cubitLogin = AuthCubit.get(context);

        return Scaffold(
          backgroundColor: Colors.white,

          // appBar: AppBar(
          //   title: Text("تسجيل الدخول"),
          //   centerTitle: true,
          //   elevation: 0,
          // ),
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: SafeArea(
              child: SingleChildScrollView(
                // physics: NeverScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.all(SizeConfig.defaultSize! * .4),
                  child: Column(
                    spacing: SizeConfig.defaultSize! * 0.4,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Image.asset("asset/images/login.png"),
                      CustomInputText(
                        controller: emailController,
                        obscureText: false,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                          labelText: "البريد الألكتروني",
                        ),
                      ),
                      // CustomInputText(
                      //   controller: passwordController,
                      //   obscureText: cubitLogin.isPassword,
                      //
                      //   decoration: InputDecoration(
                      //     prefixIcon: Icon(Icons.password),
                      //     suffixIcon: IconButton(
                      //       onPressed: () {
                      //         cubitLogin.changePasswordVisibility();
                      //       },
                      //       icon: Icon(cubitLogin.suffix),
                      //     ),
                      //     border: OutlineInputBorder(
                      //       borderRadius: BorderRadius.circular(50),
                      //     ),
                      //     labelText: "كلمة المرور",
                      //   ),
                      // ),

                      BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          var cubitLogin1 = AuthCubit.get(context);
                          return CustomInputText(
                            controller: passwordController,
                            obscureText: cubitLogin1.isPassword,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.password),
                              suffixIcon: IconButton(
                                onPressed: () {
                                  cubitLogin1.changePasswordVisibility();
                                },
                                icon: cubitLogin1.isPassword ?   Icon(Icons.visibility_off_outlined) : Icon(Icons.visibility),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                              labelText: "كلمة المرور",
                            ),
                          );
                        },
                      ),
                      ElevatedButton.icon(
                        icon: Icon(Icons.login_outlined),
                        onPressed: () {
                          cubitLogin.Login(
                            emailController.text,
                            passwordController.text,
                            context
                          ).then((onValue) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => BlocProvider<AppCubit>(
                                  create: (context) => AppCubit(),
                                  child: AppScreen(),
                                ),
                              ),
                            );
                            passwordController.text = '';
                            emailController.text = '';
                            toastification.show(
                              context: context,
                              // optional if you use ToastificationWrapper
                              title: Text("أهلا بعودتك 👌✔️"),
                              autoCloseDuration: const Duration(seconds: 5),
                            );
                          });
                        },
                        label: Text(
                          "تسجيل",
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll<Color>(
                            yellowColor,
                          ),
                        ),
                      ),


                      // Text("${token}")
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
