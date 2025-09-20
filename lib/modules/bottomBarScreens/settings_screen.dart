import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/bloc/states.dart';
import 'package:mahgoubpos/modules/orders/user_orders_screen.dart';
import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      builder: (context, state) {
        AppCubit cubit = AppCubit.get(context);
        return Scaffold(
          appBar: AppBar(title: Text('المزيد')),
          body: Column(
            children: [
              // SwitchListTile(
              //   title: Text('Dark Mode'),
              //   value: cubit.isDark,
              //   onChanged: (value) {
              //     cubit.changeAppMode(value);
              //     CacheHelper.putData(key: 'isDark', value: value);
              //   },
              // ),
              // ListTile(
              //   title: const Text('Change Language'),
              //   trailing: DropdownButton<String>(
              //     value:
              //         state is LanguageChanged
              //             ? state.languageCode
              //             : cubit.selectedLanguage,
              //     items: const [
              //       DropdownMenuItem(value: 'en', child: Text('English')),
              //       DropdownMenuItem(value: 'ar', child: Text('العربيه')),
              //     ],
              //     onChanged: (value) {
              //       if (value != null) {
              //         CacheHelper.saveData(key: 'lang', value: value).then((_) {
              //           cubit.changeLanguage(value);
              //         });
              //       }
              //     },
              //   ),
              // ),
              ListTile(
                title: Text('طلباتي'),
                trailing: Icon(Icons.shopping_cart_rounded),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => UserOrdersScreen(),));
                },
              )
            ],
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
