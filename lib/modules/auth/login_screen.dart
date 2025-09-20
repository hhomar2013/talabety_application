import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:mahgoubpos/layouts/app_screen.dart';
import 'package:mahgoubpos/modules/bloc/auth_cubit.dart';
import 'package:mahgoubpos/modules/bloc/auth_state.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/home/widgets/my_app.dart';
import 'package:mahgoubpos/shared/components/components.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/components/customInputText.dart';
import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';
import 'package:mahgoubpos/shared/util/size_config.dart';
import 'package:flutter_signin_button/flutter_signin_button.dart';
import 'package:toastification/toastification.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      builder: (context, state) {
        var cubitLogin = AuthCubit.get(context);
        return Scaffold(
          backgroundColor: Colors.white,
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
                                icon:
                                    cubitLogin1.isPassword
                                        ? Icon(Icons.visibility_off_outlined)
                                        : Icon(Icons.visibility),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(50),
                              ),
                              labelText: "كلمة المرور",
                            ),
                          );
                        },
                      ),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed:
                              state is AuthLoadingState
                                  ? null
                                  : () {
                                    cubitLogin.Login(
                                      emailController.text,
                                      passwordController.text,
                                      context,
                                    ).then((onValue) {
                                      emailController.text = '';
                                      passwordController.text = '';
                                    });
                                  },
                          style: ButtonStyle(
                            backgroundColor: WidgetStatePropertyAll<Color>(
                              yellowColor,
                            ),
                          ),
                          child:
                              state is AuthLoadingState
                                  ? const SizedBox(
                                    width: 24,
                                    height: 24,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                  : const Text(
                                    "دخول",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 15,
                                    ),
                                  ),
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            'ليس لديك حساب؟',
                            style: TextStyle(fontSize: 17),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: Text(
                              "إنشاء حساب جديد",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
      listener: (BuildContext context, state) {
        final tokenCustomer = CacheHelper.getData2(key: 'token');
        if (tokenCustomer != 'false') {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder:
                  (context) => BlocProvider<AppCubit>(
                    create: (context) => AppCubit(),
                    child: myAppScreen(),
                  ),
            ),
            (route) => false,
          );
        }

        if (state is AuthSuccessState) {
          final appCubit = context.read<AppCubit>();
          appCubit.getPaymentMethods();
          appCubit.getFaqs();
          appCubit.getVendors();
          appCubit.getTips();
          appCubit.getSliders();
          appCubit.getStores();
          appCubit.getCategories();
          appCubit.loadSavedLanguage();
          appCubit.fetchWhatsAppNumber();
        }
      },
    );
  }
}
