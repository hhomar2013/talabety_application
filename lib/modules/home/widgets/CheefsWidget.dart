import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/bloc/states.dart';
import 'package:mahgoubpos/modules/bottomBarScreens/cheefs_screen.dart';
import 'package:mahgoubpos/modules/widgets/SctionTitle.dart';
import 'package:mahgoubpos/modules/widgets/toast.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/util/size_config.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:toastification/toastification.dart';

class CheefWidget extends StatelessWidget {
  const CheefWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = AppCubit.get(context);
    final itemCount = cubit.vendors.length;
    return BlocConsumer<AppCubit, AppStates>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitleScreen(title: "الشيف"),
            SizedBox(
              width: double.maxFinite,
              height: SizeConfig.defaultSize! * 1,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: itemCount + 1, // نضيف عنصر لـ "عرض المزيد"
                itemBuilder: (context, index) {
                  if (index < itemCount) {
                    final vendor = cubit.vendors[index];
                    final logoUrl = vendor['logo'] ?? '';
                    final safeUrl = Uri.encodeFull(logoUrl);
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: GestureDetector(
                        // onTap: () {
                        //   showBarModalBottomSheet(
                        //     context: context,
                        //     builder:
                        //         (context) => Padding(
                        //           padding: const EdgeInsets.all(
                        //             defualtPadding * 5,
                        //           ),
                        //           child: SafeArea(
                        //             child: SingleChildScrollView(
                        //               // ✅ بدل Expanded
                        //               child: Column(
                        //                 crossAxisAlignment:
                        //                     CrossAxisAlignment.end,
                        //                 children: [
                        //                   Card(
                        //                     clipBehavior: Clip.antiAlias,
                        //                     child: CachedNetworkImage(
                        //                       imageUrl: safeUrl,
                        //                       width: double.infinity,
                        //                       height:
                        //                           SizeConfig.defaultSize! * 3.5,
                        //                       fit: BoxFit.fill,
                        //                       placeholder:
                        //                           (context, url) => Center(
                        //                             child:
                        //                                 CircularProgressIndicator(
                        //                                   color: primaryColor,
                        //                                 ),
                        //                           ),
                        //                       errorWidget:
                        //                           (context, url, error) =>
                        //                               const Icon(
                        //                                 Icons.broken_image,
                        //                                 size: 50,
                        //                                 color: Colors.grey,
                        //                               ),
                        //                     ),
                        //                   ),
                        //                   const Divider(),
                        //                   Text(
                        //                     vendor['nameAr'] ?? '',
                        //                     style: TextStyle(
                        //                       fontSize: 25,
                        //                       color: primaryColor,
                        //                       fontWeight: FontWeight.bold,
                        //                     ),
                        //                   ),
                        //                   const SizedBox(height: 8),
                        //                   Html(
                        //                     data: vendor['descriptionAr'] ?? '',
                        //                   ),
                        //                   const Divider(height: 5),
                        //                   TextButton(
                        //                     onPressed: () {
                        //                       toastification.show(
                        //                         context: context,
                        //                         title: Text('Hello, world!'),
                        //                         autoCloseDuration:
                        //                             const Duration(seconds: 5),
                        //                       );
                        //                     },
                        //                     style: TextButton.styleFrom(
                        //                       backgroundColor: Colors.green,
                        //                       foregroundColor: Colors.white,
                        //                       elevation: 2,
                        //                       padding:
                        //                           const EdgeInsets.symmetric(
                        //                             horizontal: 20,
                        //                             vertical: 12,
                        //                           ),
                        //                       shape: RoundedRectangleBorder(
                        //                         borderRadius:
                        //                             BorderRadius.circular(20),
                        //                       ),
                        //                     ),
                        //                     child: const Center(
                        //                       child: Text("طلب خارجي"),
                        //                     ),
                        //                   ),
                        //                 ],
                        //               ),
                        //             ),
                        //           ),
                        //         ),
                        //   );
                        // },
                        child: ClipOval(
                          clipBehavior: Clip.antiAlias,
                          child: CachedNetworkImage(
                            imageUrl: safeUrl,
                            fit: BoxFit.fill,
                            width: SizeConfig.defaultSize,
                            placeholder:
                                (context, url) => const Center(
                                  child: CircularProgressIndicator(),
                                ),
                            errorWidget:
                                (context, url, error) => const Icon(
                                  Icons.broken_image,
                                  size: 40,
                                  color: Colors.grey,
                                ),
                          ),
                        ),
                      ),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.all(2),
                      child: TextButton(
                        onPressed: () {
                          var cubit = AppCubit.get(context);
                          cubit.changeBottomNavBar(1);
                        },
                        child: const Text(
                        'المزيد',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // style: TextButton.styleFrom(
                        //   backgroundColor: primaryColor,
                        // ),
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        );
      },
      listener: (context, state) {},
    );
  }
}
