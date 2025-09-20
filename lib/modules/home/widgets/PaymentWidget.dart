import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/bloc/states.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/util/size_config.dart';

class PaymentWidget extends StatelessWidget {
  const PaymentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {},
      builder: (BuildContext context, state) {
        var cubit = AppCubit.get(context);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.security, color: Colors.green, size: 18),
                SizedBox(width: 5),
                Text(
                  "طرق دفع آمنة",
                  style: TextStyle(color: Colors.green, fontSize: 18),
                ),
              ],
            ),
            SizedBox(
              height: SizeConfig.defaultSize,
              child: GridView.count(
                padding: EdgeInsets.symmetric(horizontal: 30),
                crossAxisCount: 4,
                children: List.generate(cubit.payment_methods.length, (index) {
                  return CachedNetworkImage(
                    imageUrl: cubit.payment_methods[index]['image'],
                    height: SizeConfig.defaultSize! * 1.5,
                    width: SizeConfig.defaultSize! * 1.5,
                    fit: BoxFit.fill,
                    placeholder:
                        (context, url) =>
                            Center(child: CircularProgressIndicator()),
                  );
                }),
              ),
            ),
          ],
        );
      },
    );
  }
}
