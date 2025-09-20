// import 'dart:convert';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:card_swiper/card_swiper.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_html/flutter_html.dart';
// import 'package:mahgoubpos/modules/bloc/cubit.dart';
// import 'package:mahgoubpos/modules/bloc/states.dart';
// import 'package:mahgoubpos/modules/home/widgets/CheefsWidget.dart';
// import 'package:mahgoubpos/modules/home/widgets/PaymentWidget.dart';
// import 'package:mahgoubpos/modules/home/widgets/SecureWidget.dart';
// import 'package:mahgoubpos/modules/home/widgets/StoresWidget.dart';
// import 'package:mahgoubpos/modules/home/widgets/faqWidget.dart';
// import 'package:mahgoubpos/modules/home/widgets/joinUs.dart';
// import 'package:mahgoubpos/modules/home/widgets/offersWidget.dart';
// import 'package:mahgoubpos/modules/home/widgets/slidersWidget.dart';
// import 'package:mahgoubpos/modules/home/widgets/storyWidget.dart';
// import 'package:mahgoubpos/modules/home/widgets/tips.dart';
// import 'package:mahgoubpos/modules/home/widgets/torathCheefs.dart';
// import 'package:mahgoubpos/shared/components/constant.dart';
// import 'package:mahgoubpos/shared/components/customBottomSheet.dart';
// import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';
// import 'package:mahgoubpos/shared/util/size_config.dart';
// import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'package:status_view/status_view.dart';
// import 'package:story_view/controller/story_controller.dart';
// import "package:story_view/story_view.dart";
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final StoryController _controller = StoryController();
//     final Size size = MediaQuery.of(context).size;
//     return BlocConsumer<AppCubit, AppStates>(
//       builder: (context, state) {
//         var cubit = AppCubit.get(context);
//         int numberOfStatus = 0;
//         if (cubit.tips.isNotEmpty) {
//           final firstTip = cubit.tips.first;
//           // final List<dynamic> subTips = jsonDecode(firstTip['sub_tips']);
//           // numberOfStatus = subTips.length;
//         }
//         return Stack(
//           children: [
//             RefreshIndicator(
//               onRefresh: () async{
//                 cubit.getPaymentMethods();
//                 cubit.getFaqs();
//                 cubit.getOffers();
//                 cubit.getTips();
//                 cubit.getStores();
//                 cubit.getAppInfo();
//                 cubit.getSliders();
//                 cubit.getVendors();
//               },
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SlidersWidget(),
//                     SizedBox(height: SizeConfig.defaultSize! * .1),
//                     tipsScreen(),
//                     SizedBox(height: SizeConfig.defaultSize! * .1),
//                     StoresScreen(),
//                     SizedBox(height: SizeConfig.defaultSize! * .3),
//                     CheefWidget(),
//                     SizedBox(height: SizeConfig.defaultSize! * .3),
//                     TorathCheefs(),
//                     SizedBox(height: SizeConfig.defaultSize! * .3),
//                     Card(
//                       clipBehavior: Clip.antiAlias,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       margin: EdgeInsets.symmetric(horizontal: 15),
//                       color: Colors.green,
//                       child: Image(
//                         image: AssetImage("asset/images/flag.png"),
//                         fit: BoxFit.fill,
//                         width: double.infinity,
//                         height: SizeConfig.defaultSize! * 2.8,
//                       ),
//                     ), //KSA FLAG
//                     SizedBox(height: SizeConfig.defaultSize! * .2),
//                     OffersWidget(),
//                     SizedBox(height: SizeConfig.defaultSize! * .3),
//                     JoinusWidget(),
//                     SizedBox(height: SizeConfig.defaultSize! * .3),
//                     FaqWidget(),
//                     // SizedBox(height: SizeConfig.defaultSize! * .1),
//                     SecureWidget(),
//                     SizedBox(height: SizeConfig.defaultSize! * .1),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children:  [
//                         Icon(Icons.security, color: Colors.green, size: 18),
//                         SizedBox(width: 5),
//                         Text(
//                           "طرق دفع آمنة",
//                           style: TextStyle(color: Colors.green, fontSize: 18),
//                         ),
//
//                       ],
//
//                     ),
//                     PaymentWidget()
//                   ],
//                 ),
//               ),
//             ),
//             Container(
//               width: double.infinity,
//               height: 10,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(15),
//                   bottomRight: Radius.circular(15),
//                 ),
//
//                 // boxShadow: [
//                 //   BoxShadow(
//                 //     color: Colors.grey.withOpacity(0.5),
//                 //     spreadRadius: 1,
//                 //     blurRadius: 5,
//                 //     offset: Offset(0, 3), // changes position of shadow
//                 //   ),
//                 // ],
//               ),
//             ),
//           ],
//         );
//       },
//       listener: (context, state) {},
//     );
//   }
// }
/*-----------------------------------------------------------------------------*/

import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:mahgoubpos/models/AppSettingModel.dart';
import 'package:mahgoubpos/modules/Carts/cheefCart/cheef_cart_screen.dart';
import 'package:mahgoubpos/modules/bloc/AppSettingCubit.dart';
import 'package:mahgoubpos/modules/bloc/AppSettingsState.dart';
import 'package:mahgoubpos/modules/bloc/cheef_cart_cubit.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/bloc/states.dart';
import 'package:mahgoubpos/modules/home/widgets/CheefsWidget.dart';
import 'package:mahgoubpos/modules/home/widgets/PaymentWidget.dart';
import 'package:mahgoubpos/modules/home/widgets/SecureWidget.dart';
import 'package:mahgoubpos/modules/home/widgets/StoresWidget.dart';
import 'package:mahgoubpos/modules/home/widgets/faqWidget.dart';
import 'package:mahgoubpos/modules/home/widgets/joinUs.dart';
import 'package:mahgoubpos/modules/home/widgets/offersWidget.dart';
import 'package:mahgoubpos/modules/home/widgets/slidersWidget.dart';
import 'package:mahgoubpos/modules/home/widgets/storyWidget.dart';
import 'package:mahgoubpos/modules/home/widgets/tips.dart';
import 'package:mahgoubpos/modules/home/widgets/torathCheefs.dart';
import 'package:mahgoubpos/shared/components/AppTitleWidget.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/components/customBottomSheet.dart';
import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';
import 'package:mahgoubpos/shared/util/size_config.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:status_view/status_view.dart';
import 'package:story_view/controller/story_controller.dart';
import "package:story_view/story_view.dart";
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final StoryController _controller = StoryController();
    final Size size = MediaQuery.of(context).size;
    final List<AppSettingModel> appSetting;
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);

        return Scaffold(
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              cubit.openWhatsApp();
            },
            elevation: 10,
            backgroundColor: Colors.green,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(
              PhosphorIconsLight.whatsappLogo,
              color: Colors.white,
              size: 35,
            ),
          ),
          appBar: AppBar(
            surfaceTintColor: Colors.transparent,
            backgroundColor: Colors.white,
            elevation: 0,
            title: const AppTitleWidget(),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: IconButton(
                  icon: Icon(Icons.shopping_cart, color: Colors.blueGrey),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (_) => BlocProvider.value(
                              value: CheefCartCubit.get(context),
                              child: CheefCartScreen(),
                            ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: Stack(
              children: [
                RefreshIndicator(
                  onRefresh: () async {
                    cubit.loadAppData();
                    cubit.changeSelectedCategory(0);
                  },
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(child: SlidersWidget()),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: SizeConfig.defaultSize! * .1,
                        ),
                      ),
                      SliverToBoxAdapter(child: tipsScreen()),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: SizeConfig.defaultSize! * .1,
                        ),
                      ),
                      SliverToBoxAdapter(child: StoresScreen()),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: SizeConfig.defaultSize! * .3,
                        ),
                      ),
                      SliverToBoxAdapter(child: CheefWidget()),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: SizeConfig.defaultSize! * .3,
                        ),
                      ),
                      SliverToBoxAdapter(child: TorathCheefs()),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: SizeConfig.defaultSize! * .3,
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: Card(
                          clipBehavior: Clip.antiAlias,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 15),
                          color: Colors.green,
                          child: Image(
                            image: AssetImage("asset/images/flag.png"),
                            fit: BoxFit.fill,
                            width: double.infinity,
                            height: SizeConfig.defaultSize! * 2.8,
                          ),
                        ),
                      ),
                      // SliverToBoxAdapter(child: SizedBox(height: SizeConfig.defaultSize! * .2)),
                      // SliverToBoxAdapter(child: OffersWidget()),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: SizeConfig.defaultSize! * .3,
                        ),
                      ),
                      SliverToBoxAdapter(child: JoinusWidget()),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: SizeConfig.defaultSize! * .3,
                        ),
                      ),
                      SliverToBoxAdapter(child: FaqWidget()),
                      SliverToBoxAdapter(child: SecureWidget()),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: SizeConfig.defaultSize! * .1,
                        ),
                      ),
                      SliverToBoxAdapter(child: PaymentWidget()),
                      SliverToBoxAdapter(child: SizedBox(height: 50)),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
