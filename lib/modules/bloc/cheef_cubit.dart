import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/models/cheefCartModel.dart';
import 'package:mahgoubpos/models/vendor_items_model.dart';
import 'package:mahgoubpos/models/vendor_section_model.dart';
import 'package:mahgoubpos/modules/bloc/cheef_state.dart';
import 'package:mahgoubpos/modules/cheefs/widgets/chef_product_details.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/network/online/dio_helper.dart';

class cheefCubit extends Cubit<CheefState> {
  cheefCubit() : super(CheefInitialState());

  static cheefCubit get(context) => BlocProvider.of(context);

  List<dynamic> Categories = [];
  int? selectedCategoryId;
  int? cheefID;
  int selectedVariantIndex = 0;
  List<int> quantities = [];

  List<VendorSectionModel> Categories_list = [];

  void CallCheefCategories(int cheefID) {
    emit(CheefLoadCategories());
    DioHelper.getData(url: '/vendor/categories/${cheefID}')
        .then((value) {
          Categories_list =
              (value.data['data'] as List)
                  .map((e) => VendorSectionModel.fromJson(e))
                  .toList();
          // print("Categories List ${Categories_list}");
          emit(CheefGetCategories());
        })
        .catchError((error) {
          emit(CheefErrorCategories(error.toString()));
        });
  }

  void changeSelectedCategory(int? id) {
    selectedCategoryId = id;
    getProducts(selectedCategoryId!);
    emit(GetCategoriesState());
  }

  List<VendorItemsModel> products = [];

  void getProducts(int categoryId) {
    emit(CheefLoadProductState());
    products = [];
    int? id = categoryId;
    if (id != 0) {
      DioHelper.getData(url: '/vendor/items/$id').then((value) {
        products =
            (value.data['data'] as List)
                .map((e) => VendorItemsModel.fromJson(e))
                .toList();
        emit(CheefGetProductsState());
      });
    } else {
      emit(CheefLoadProductState());
      products = [];
      DioHelper.getData(url: '/vendor/items/show_all/${this.cheefID}').then((
        value,
      ) {
        products =
            (value.data['data'] as List)
                .map((e) => VendorItemsModel.fromJson(e))
                .toList();
        // print("${value.data['data']}");
        emit(CheefGetProductsState());
      });
    }
  }

  //   qty lists
  void initQuantities(int length) {
    quantities = List.filled(length, 1); // الكمية الافتراضية 1
  }

  void loadProduct(VendorItemsModel product) {
    selectedVariantIndex = 0; // reset
    emit(CheefProductLoaded(product));
  }

  void changeVariantIndex(int index) {
    selectedVariantIndex = index;
    emit(CheefVariantChanged());
  }

  void increaseQty(int index) {
    quantities[index]++;
    emit(CheefQuantityChanged());
  }

  void decreaseQty(int index) {
    if (quantities[index] > 1) {
      quantities[index]--;
      emit(CheefQuantityChanged());
    }
  }

  Future<void> storeToCart({
    required int customerId,
    required int itemId,
    required int itemVariationId,
    required int quantity,
    required double price,
    required double total,
    required String token,
  }) async {
    emit(StoreCartLoadingState());
    try {
      final response = await DioHelper.postData(
        url: "/cheef-cart/store",
        data: {
          "customer_id": customerId,
          "item_id": itemId,
          "item_variation_id": itemVariationId,
          "quantity": quantity,
          "price": price,
          "total": total,
        },
        options: Options(headers: {"Authorization": "Bearer $token"}),
      ).then((value){
        print("Store to cart : ${value.data['data']}");
        emit(StoreCartSuccessState());
      });


    } catch (e) {
      print("❌ Error storing cart: $e");
      emit(StoreCartErrorState(e.toString()));
    }
  }




}
