import 'package:flutter/material.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/components/customBottomSheet.dart';
import 'package:mahgoubpos/shared/util/size_config.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:toastification/toastification.dart';


class OutOrderScreen extends StatelessWidget {
  Map<dynamic, dynamic>? chef;

  OutOrderScreen(this.chef, {super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text("${chef?['nameAr']}", style: TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),),
          elevation: 0,
        ),
        body: Container(
          height: double.maxFinite,
          width: double.maxFinite,
          decoration: BoxDecoration(
              color: Colors.white70,
              borderRadius: BorderRadius.circular(20)
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
            child: Column(spacing: 20,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Expanded(

                  child: Text(
                    "للطلب الخارجي برجاء تسديد الرسوم و قدرها \n 100 ريال سعودي.",
                    style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 3
                    ),),

                ),
                if(chef?['IsOnline'] == "1")
                  SizedBox(
                    height: 50,
                    width: double.maxFinite,
                    child: TextButton(
                      onPressed: () {
                        // toastification.show(
                        //   context: context,
                        //   // optional if you use ToastificationWrapper
                        //   title: Text('Hello, world!'),
                        //   autoCloseDuration: const Duration(
                        //     seconds: 5,
                        //   ),
                        // );
                        showBarModalBottomSheet(context: context, builder: (context) {
                            return Container(
                              width: double.maxFinite,
                              height: SizeConfig.defaultSize! * 5,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15)),
                                  color: Colors.deepPurple
                              ),
                            );
                        }, );
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        elevation: 2,
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(20),
                        ),
                      ),
                      child: Center(
                        child: Text("أطلب الاُن", style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),),
                      ),
                    ),
                  )
                else
                  SizedBox(
                    height: 50,
                    width: double.maxFinite,
                    child: TextButton(
                      onPressed: () => null,
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        elevation: 2,
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(20),
                        ),
                      ),
                      child: Center(
                        child: Text("الشيف غير متاح الان", style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),),
                      ),
                    ),
                  )

              ],
            ),
          ),
        ),
      ),
    );
  }
}
