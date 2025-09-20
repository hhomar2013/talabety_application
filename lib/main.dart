// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mahgoubpos/layouts/app_screen.dart';
// import 'package:mahgoubpos/modules/auth/login_screen.dart';
// import 'package:mahgoubpos/modules/bloc/AppSettingCubit.dart';
// import 'package:mahgoubpos/modules/bloc/cheef_cart_cubit.dart';
// import 'package:mahgoubpos/modules/bloc/cheef_cubit.dart';
// import 'package:mahgoubpos/modules/bloc/cubit.dart';
// import 'package:mahgoubpos/modules/bloc/customer_cubit.dart';
// import 'package:mahgoubpos/modules/bloc/onBoard_cubit.dart';
// import 'package:mahgoubpos/modules/home/widgets/my_app.dart';
// import 'package:mahgoubpos/modules/localtion/widget/location_screen.dart';
// import 'package:mahgoubpos/modules/onBoard/widget/onBoard_screen.dart';
// import 'package:mahgoubpos/shared/blocObserver.dart';
// import 'package:mahgoubpos/shared/components/constant.dart';
// import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';
// import 'package:mahgoubpos/shared/network/online/dio_helper.dart';
// import 'package:mahgoubpos/shared/util/size_config.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:toastification/toastification.dart';
// import 'firebase_options.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'modules/bloc/auth_cubit.dart';
//
// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   await CacheHelper.init();
//   Bloc.observer = MyBlocObserver();
//   DioHelper.init();
//
//   final prefs = await SharedPreferences.getInstance();
//   final initialLanguage = prefs.getString('lang') ?? 'en';
//   final initialOnBoard = prefs.getString('onBoarding');
//   final tokenCustomer = CacheHelper.getData2(key: 'token');
//   // print("token login ${tokenCustomer}");
//   runApp(
//     myApp(
//       initialLanguage: initialLanguage,
//       // startWidget: initialOnBoard == 'true' && tokenCustomer != 'false'
//       //     ? BlocProvider<AppCubit>(
//       //   create: (context) => AppCubit(),
//       //   child: const AppScreen(),
//       // )
//       //     :  BlocProvider<onBoardCubit>(
//       //   create: (context) => onBoardCubit(),
//       //   child: const OnboardScreen(),
//       // ),
//       startWidget: Directionality(
//         textDirection: TextDirection.rtl,
//         child: MultiBlocProvider(
//           providers: [
//             BlocProvider(create: (_) => AuthCubit()),
//             BlocProvider(create: (_) => onBoardCubit()),
//             BlocProvider(create: (_) => AppSettingsCubit()..getAppInfo()),
//             BlocProvider(
//               create:
//                   (_) =>
//                       AppCubit()
//                         ..getPaymentMethods()
//                         ..getFaqs()
//                         ..getOffers()
//                         ..getVendors()
//                         ..getTips()
//                         ..getSliders()
//                         ..getStores()
//                         ..getCategories()
//                         ..loadSavedLanguage()
//                         ..fetchWhatsAppNumber(),
//
//             ),
//             BlocProvider(create: (_) => CustomerCubit()),
//             BlocProvider(create: (_) => cheefCubit()),
//             BlocProvider(create: (_) => CheefCartCubit()..getCart()),
//           ],
//           child:
//               initialOnBoard == 'true' && tokenCustomer != 'false'
//                   ? const myAppScreen()
//                   : const OnboardScreen(),
//         ),
//       ),
//     ),
//   );
// }
//
// class myApp extends StatelessWidget {
//   final Widget startWidget;
//   const myApp({required String initialLanguage, required this.startWidget});
//
//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return ToastificationWrapper(
//       config: ToastificationConfig(
//         maxTitleLines: 2,
//         maxDescriptionLines: 6,
//         marginBuilder:
//             (context, alignment) => const EdgeInsets.fromLTRB(0, 16, 0, 110),
//       ),
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: startWidget,
//         theme: ThemeData(
//           fontFamily: 'Cairo',
//           textTheme: TextTheme(
//             displayLarge: TextStyle(color: primaryColor),
//             displayMedium: TextStyle(color: primaryColor),
//             bodyLarge: TextStyle(color: primaryColor),
//             bodyMedium: TextStyle(color: primaryColor),
//             titleSmall: TextStyle(color: primaryColor),
//             titleMedium: TextStyle(color: primaryColor),
//             labelLarge: TextStyle(color: primaryColor),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/layouts/app_screen.dart';
import 'package:mahgoubpos/modules/auth/login_screen.dart';
import 'package:mahgoubpos/modules/bloc/AppSettingCubit.dart';
import 'package:mahgoubpos/modules/bloc/cheef_cart_cubit.dart';
import 'package:mahgoubpos/modules/bloc/cheef_cubit.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/bloc/customer_cubit.dart';
import 'package:mahgoubpos/modules/bloc/onBoard_cubit.dart';
import 'package:mahgoubpos/modules/home/widgets/my_app.dart';
import 'package:mahgoubpos/modules/localtion/widget/location_screen.dart';
import 'package:mahgoubpos/modules/onBoard/widget/onBoard_screen.dart';
import 'package:mahgoubpos/shared/blocObserver.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';
import 'package:mahgoubpos/shared/network/online/dio_helper.dart';
import 'package:mahgoubpos/shared/util/size_config.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:toastification/toastification.dart';
import 'firebase_options.dart';
import 'package:google_fonts/google_fonts.dart';
import 'modules/bloc/auth_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await CacheHelper.init();
  Bloc.observer = MyBlocObserver();
  DioHelper.init();

  final prefs = await SharedPreferences.getInstance();
  final initialLanguage = prefs.getString('lang') ?? 'en';
  final initialOnBoard = prefs.getString('onBoarding');
  final tokenCustomer = CacheHelper.getData2(key: 'token');

  runApp(
    MyApp(
      startWidget:
          (initialOnBoard == 'true' && tokenCustomer != 'false')
              ? const myAppScreen()
              : const OnboardScreen(),
    ),
  );
}

class MyApp extends StatelessWidget {
  final Widget startWidget;

  const MyApp({super.key, required this.startWidget});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AppCubit()..loadAppData()),
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => onBoardCubit()),
        BlocProvider(create: (_) => AppSettingsCubit()..getAppInfo()),
        BlocProvider(create: (_) => CustomerCubit()),
        BlocProvider(create: (_) => cheefCubit()),
        BlocProvider(create: (_) => CheefCartCubit()..getCart()),
      ],
      child: ToastificationWrapper(
        config: ToastificationConfig(
          maxTitleLines: 2,
          maxDescriptionLines: 6,
          marginBuilder:
              (context, alignment) => const EdgeInsets.fromLTRB(0, 16, 0, 110),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Directionality(
            textDirection: TextDirection.rtl,
            child: startWidget,
          ),
          theme: ThemeData(
            fontFamily: 'Cairo',
            textTheme: TextTheme(
              displayLarge: TextStyle(color: primaryColor),
              displayMedium: TextStyle(color: primaryColor),
              bodyLarge: TextStyle(color: primaryColor),
              bodyMedium: TextStyle(color: primaryColor),
              titleSmall: TextStyle(color: primaryColor),
              titleMedium: TextStyle(color: primaryColor),
              labelLarge: TextStyle(color: primaryColor),
            ),
          ),
        ),
      ),
    );
  }
}
