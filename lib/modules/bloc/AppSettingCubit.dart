import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/models/AppSettingModel.dart';
import 'package:mahgoubpos/shared/network/online/dio_helper.dart';
import 'AppSettingsState.dart';

class AppSettingsCubit extends Cubit<AppSettingsState> {
  AppSettingsCubit() : super(AppSettingsInitial());

  List<AppSettingModel> appSetting = [];

  void getAppInfo() {
    emit(AppLoadAppInfoState());

    DioHelper.getData(url: '/settings')
        .then((value) {
          final jsonData = value.data['data'];

          // تحويل Map إلى Model
          final settingsModel = AppSettingModel.fromJson(jsonData);

          appSetting = [settingsModel];
          print("Settings : ${appSetting}");
          emit(AppGetAppInfoState());
        })
        .catchError((onError) {
          print("App Setting error : ${onError.toString()}");
          emit(AppInfoErrorState(onError.toString()));
        });
  }
}
