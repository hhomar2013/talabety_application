import 'package:conditional_builder_null_safety/example/example.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/modules/auth/login_screen.dart';
import 'package:mahgoubpos/modules/bloc/AppSettingCubit.dart';
import 'package:mahgoubpos/modules/bloc/auth_cubit.dart';
import 'package:mahgoubpos/modules/bloc/cheef_cubit.dart';
import 'package:mahgoubpos/modules/bloc/customer_cubit.dart';
import 'package:mahgoubpos/modules/bloc/onBoard_cubit.dart';
import 'package:mahgoubpos/modules/home/widgets/my_app.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/bloc/states.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:mahgoubpos/modules/localtion/cubit/location_cubit.dart';
import 'package:mahgoubpos/modules/localtion/widget/location_screen.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class AppScreen extends StatelessWidget {
  const AppScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return  myAppScreen();
  }
}
