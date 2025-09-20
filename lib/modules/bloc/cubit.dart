import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/layouts/app_screen.dart';
import 'package:mahgoubpos/models/AppSettingModel.dart';
import 'package:mahgoubpos/models/slidersModel.dart';
import 'package:mahgoubpos/modules/bloc/states.dart';
import 'package:mahgoubpos/modules/bottomBarScreens/home_screen.dart';
import 'package:mahgoubpos/modules/bottomBarScreens/offers_screen.dart';
import 'package:mahgoubpos/modules/bottomBarScreens/profile_screen.dart';
import 'package:mahgoubpos/modules/bottomBarScreens/cheefs_screen.dart';
import 'package:mahgoubpos/modules/bottomBarScreens/settings_screen.dart';
import 'package:mahgoubpos/modules/customer/profile/CustomerProfileScreen.dart';
import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';
import 'package:mahgoubpos/shared/network/online/dio_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/MainTipModel.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialState());

  static AppCubit get(context) => BlocProvider.of(context);

  int selectedIndex = 0;
  bool selectedVariantIndex = false;
  int currentIndex = 0;
  String? selectedLanguage = 'en';
  final selectedColor = Colors.blue;
  bool isDark = false;
  int? selectedCategoryId;
  Map<String, dynamic> selectedOptions = {};
  int? openedFaqIndex;

  Future<void> loadAppData() async {
    emit(AppLoadingState());
    await Future.wait([
      getSliders(),
      getTips(),
      getStores(),
      getVendors(),
      getCategories(),
      getFaqs(),
      getPaymentMethods(),
      fetchWhatsAppNumber(),
    ]).then((onValue) {
      emit(AppReadyState());
    });
  }

  void toggleFaq(int index) {
    if (openedFaqIndex == index) {
      openedFaqIndex = null; // لو ضغط عليه وهو مفتوح، يقفله
    } else {
      openedFaqIndex = index; // يفتح الجديد ويقفل الباقي
    }
    emit(FaqToggledState()); // عرف الحالة دي لو مش موجودة
  }

  void selectOption(String attributeName, String optionName) {
    selectedOptions[attributeName] = optionName;
    emit(ProductVariationSelectedState());
  }

  void AppChangeSelectedVariantIndex() {
    selectedVariantIndex = !selectedVariantIndex;
    emit(AppChangeSelectedVariantIndexState());
  }

  void changeSelectedCategory(int? id) {
    selectedCategoryId = id;
    getProducts(selectedCategoryId!);
    emit(ChangeCategoryState());
  }

  void changeBottomNavBar(int index) {
    currentIndex = index;
    emit(AppChangeBottomNavBarState());
  }

  void changeListItem(int index) {
    selectedIndex = index;
    emit(AppChangeListItem());
  }

  List<Image> imageList = [
    Image(image: AssetImage('asset/images/1.jpg'), fit: BoxFit.fill),
    Image(image: AssetImage('asset/images/5.png'), fit: BoxFit.fill),
    Image(image: AssetImage('asset/images/3.png'), fit: BoxFit.fill),
    Image(image: AssetImage('asset/images/4.png'), fit: BoxFit.fill),
  ];
  List<IconData> iconList = [
    Icons.home,
    Icons.search,
    Icons.sell,
    Icons.person,
    Icons.settings,
  ];
  List textBar = ["Mahgoub Shop", 'بحث', 'تسوق', 'الملف الشخصي', 'الإعدادات'];
  List<Widget> screens = [
    HomeScreen(),
    CheefsScreen(),
    OffersScreen(),
    CustomerProfileScreen(),
    // ProfileScreen(),
    SettingsScreen(),
  ];

  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.fastfood, 'label': 'Burger'},
    {'icon': Icons.local_pizza, 'label': 'Pizza'},
    {'icon': Icons.lunch_dining, 'label': 'Sandwich'},
  ];
  List<dynamic> Categories_list = [];

  Future<void> getCategories() async {
    emit(AppLoadCategories());
    await DioHelper.getData(url: '/categories')
        .then((value) {
          Categories_list = value.data['data'];
          // print("Categories List ${Categories_list}");
          emit(AppGetCategories());
        })
        .catchError((error) {
          emit(AppErrorCategories(error.toString()));
        });
  }

  List<dynamic> products = [];

  Future<void> getProducts(int categoryId) async {
    emit(AppLoadProductState());
    products = [];
    int? id = categoryId;
    if (id != 0) {
      await DioHelper.getData(url: '/products/show/$id').then((value) {
        products = value.data['data'];
        print(value.data);
        // print('catId: ${id}');
        emit(AppGetProductsState());
      });
    } else {
      DioHelper.getData(url: '/products').then((value) {
        products = value.data['data'];
        print(value.data);
        // print('catId: ${id}');
        emit(AppGetProductsState());
      });
    }
  }

  void changeAppMode(bool isDark) {
    this.isDark = isDark;
    // print('isDark: $isDark');
    emit(AppChangeAppModeState());
  }

  void changeLanguage(String lang) {
    selectedLanguage = lang;
    // print('selectedLanguage: $selectedLanguage');
    emit(AppChangeAppLanguageState());
  }

  void getLanguage(String lang) {
    selectedLanguage = lang;
    emit(AppChangeAppDirectionState());
  }

  Future<void> loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguage = prefs.getString('lang') ?? 'en';
    selectedLanguage = savedLanguage;
    // print('Saved language: $savedLanguage');
    emit(LanguageChanged(savedLanguage));
  }

  //Load Saved Language
  List<dynamic> slidersList = [];

  Future<void> getSliders() async {
    slidersList = [];
    emit(AppLoadSlidersStatus());
    await DioHelper.getData(url: '/sliders')
        .then((value) {
          slidersList = value.data['data'];
          // print('Sliders: ${slidersList}');
          emit(AppGetSlidersStatus());
        })
        .catchError((onError) {
          emit(AppErrorSlidersStatus(onError.toString()));
        });
  }

  //sliders
  List<dynamic> storesList = [];

  Future<void> getStores() async {
    slidersList = [];
    emit(AppLoadStoresStatus());
    await DioHelper.getData(url: '/stores')
        .then((value) {
          storesList = value.data['data'];
          // print('Stores: ${storesList}');
          emit(AppGetStoresStatus());
        })
        .catchError((onError) {
          emit(AppErrorStoresStatus(onError.toString()));
        });
  }

  //Stores
  List<dynamic> vendors = [];

  Future<void> getVendors() async {
    vendors = [];
    emit(AppLoadVendorsState());
    await DioHelper.getData(url: '/vendors')
        .then((value) {
          vendors = value.data['data'];
          //  print('Vendors: ${vendors}');
          emit(AppGetVendorsState());
        })
        .catchError((onError) {
          emit(AppErrorVendorsState(onError.toString()));
          print('Vendors: ${onError.toString()}');
        });
  }

  //vendors
  List<dynamic> tips = [];
  List<dynamic> supTips = [];

  Future<void> getTips() async {
    supTips = [];
    tips = [];
    emit(tipsLoadState());
    await DioHelper.getData(url: '/tips').then((value) {
      tips = value.data['data'];
      emit((tipsGetState()));
    });
  }

  String getValidImageUrl(String? url) {
    if (url != null && url.isNotEmpty && url.startsWith('http')) {
      return url;
    } else {
      return 'https://via.placeholder.com/150';
    }
  }

  List<dynamic> offers = [];

  Future<void> getOffers() async {
    offers = [];
    emit(AppLoadOffersState());
    await DioHelper.getData(url: '/offers')
        .then((value) {
          offers = value.data['data'];
          // print('Offers: ${offers}');
          emit(AppGetOffersState());
        })
        .catchError((onError) {
          emit(AppErrorOffersState(onError.toString()));
          print("error offers ${onError.toString()}");
        });
  }

  List<dynamic> faqs = [];

  Future<void> getFaqs() async {
    faqs = [];
    emit(AppLoadFaqsState());
    await DioHelper.getData(url: '/faq')
        .then((value) {
          faqs = value.data['data'];
          // print("FAQ : ${faqs}");
          emit(AppGetFaqsState());
        })
        .catchError((onError) {
          emit(AppErrorFaqsState(onError.toString()));
        });
  }

  List<dynamic> payment_methods = [];

  Future<void> getPaymentMethods() async {
    payment_methods = [];
    emit(AppLoadPaymentMethodsStatus());
    await DioHelper.getData(url: '/PaymentMethods')
        .then((value) {
          payment_methods = value.data['data'];
          // print("Payment Methods ${payment_methods}");
        })
        .catchError((onError) {
          emit(AppErrorPaymentMethodsState(onError.toString()));
        });
  }

  double calculateTotalPrice(double basePrice, List variations) {
    double total = basePrice;

    for (var variant in variations) {
      final attrName = variant['attribute']['name']['ar'];
      final selectedName = selectedOptions[attrName];

      if (selectedName != null) {
        List options;
        if (variant['options'] is String) {
          options = jsonDecode(variant['options']);
        } else {
          options = variant['options'];
        }

        final selectedOption = options.firstWhere(
          (option) => option['name']['ar'] == selectedName,
          orElse: () => null,
        );

        if (selectedOption != null) {
          total += double.tryParse(selectedOption['price'].toString()) ?? 0.0;
        }
      }
    }

    return total;
  }

  void reservation(
    String name,
    String phone,
    String email,
    String address,
    String info,
    BuildContext context,
  ) {
    emit(LoadReservationsStatus());
    DioHelper.postData(
          url: "/reservations",
          data: {
            'name': name,
            'phone': phone,
            'email': email,
            'address': address,
            'info': info,
          },
        )
        .then((value) {
          emit(ReservationSavedStatus());
          if (value.data['status'] == 'success') {
            toastification.show(
              context: context,
              title: Text(
                "تم إرسال طلبك بنجاح ✔️ سوف يتم التواصل معك من قبل الإدارة .",
              ),
              autoCloseDuration: const Duration(seconds: 5),
            );
          }
        })
        .catchError((onError) {
          emit(ReservationErrorStatus(onError.toString()));
        });
  }

  String? whatsappNumber;
  String defaultMessage = "هل يمكنني معرفه المزيد عنكم ؟";

  Future<void> fetchWhatsAppNumber() async {
    emit(WhatsAppLoading());
    try {
      await DioHelper.getData2(url: '/settings').then((value) {
        whatsappNumber = value.data['data']['phone'];
        // print("settings : ${value.data['data']['phone']}");
      });
      emit(
        WhatsAppLoaded(phoneNumber: whatsappNumber!, message: defaultMessage),
      );
    } catch (e) {
      emit(WhatsAppError("خطأ في جلب رقم الواتساب: $e"));
    }
  }

  Future<void> openWhatsApp() async {
    if (whatsappNumber == null) {
      print('whatsapp : $whatsappNumber');
      Toastification().show(title: const Text("الرقم غير متاح"));
      return;
    }

    final Uri url = Uri.parse(
      "https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(defaultMessage)}",
    );

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      Toastification().show(title: const Text("تعذر فتح واتساب"));
    }
  }
}
