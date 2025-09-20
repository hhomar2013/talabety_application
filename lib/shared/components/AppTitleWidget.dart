
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/modules/bloc/AppSettingCubit.dart';
import 'package:mahgoubpos/modules/bloc/AppSettingsState.dart';

import 'constant.dart';

class AppTitleWidget extends StatelessWidget {
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final bool isArabic;

  const AppTitleWidget({
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.isArabic = true,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppSettingsCubit, AppSettingsState>(
      builder: (context, state) {
        final settings = context.watch<AppSettingsCubit>().appSetting;

        if (state is AppLoadAppInfoState || settings.isEmpty) {
          return SizedBox(
            height: fontSize ?? 20,
            width: fontSize ?? 20,
            // child: CircularProgressIndicator(color: color ?? primaryColor),
          );
        }

        return Text(
          isArabic ? settings.first.nameAr : settings.first.nameEn,
          style: TextStyle(
            color: color ?? primaryColor,
            fontWeight: fontWeight ?? FontWeight.bold,
            fontSize: fontSize ?? 18,
          ),
        );
      },
    );
  }
}
