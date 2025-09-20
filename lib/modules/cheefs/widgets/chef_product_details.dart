import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:mahgoubpos/models/vendor_items_model.dart';
import 'package:mahgoubpos/modules/bloc/cheef_cart_cubit.dart';
import 'package:mahgoubpos/modules/bloc/cheef_cubit.dart';
import 'package:mahgoubpos/modules/bloc/cheef_state.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/network/locale/cash_helper.dart';
import 'package:toastification/toastification.dart';

class ChefProductDetails extends StatelessWidget {
  final VendorItemsModel product;

  const ChefProductDetails({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<cheefCubit, CheefState>(
      listener: (context, state) {
        if (state is StoreCartSuccessState) {
          Toastification().show(title: const Text("تم الإضافة في السله"));
        }
        if (state is StoreCartErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("فشل في إضافة المنتج للسلة")),
          );
        }
      },
      builder: (context, state) {
        List variations = product.variations ?? [];
        cheefCubit cubit = cheefCubit.get(context);
        if (cubit.quantities.isEmpty && variations.isNotEmpty) {
          cubit.initQuantities(variations.length);
        }

        return Scaffold(
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  backgroundColor: Colors.transparent,
                  iconTheme: IconThemeData(
                    color: Colors.pink,
                    size: 30,
                    weight: 100,
                  ),
                  clipBehavior: Clip.antiAlias,
                  expandedHeight: 200,
                  floating: false,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    stretchModes: [StretchMode.blurBackground],
                    background: ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                      child: CachedNetworkImage(
                        imageUrl: product.image ?? "",
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                // باقي التفاصيل
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // الاسم
                        Text(
                          product.nameAr ?? "",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),

                        // السعر
                        if (variations.isNotEmpty) ...[
                          Text(
                            "${variations[cubit.selectedVariantIndex].price} ريال ",
                            style: TextStyle(fontSize: 18, color: Colors.green),
                          ),
                          SizedBox(height: 12),

                          // التحكم في الكمية
                          Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  cubit.decreaseQty(cubit.selectedVariantIndex);
                                },
                                icon: Icon(
                                  Icons.remove_circle,
                                  color: Colors.red,
                                ),
                              ),
                              Text(
                                "${cubit.quantities[cubit.selectedVariantIndex]}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  cubit.increaseQty(cubit.selectedVariantIndex);
                                },
                                icon: Icon(
                                  Icons.add_circle,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                        ],

                        SizedBox(height: 20),

                        // الـ Variants
                        Wrap(
                          spacing: 8,
                          children: List.generate(variations.length, (index) {
                            final variation = variations[index];
                            return ChoiceChip(
                              label: Text(
                                variation.name ?? "Option",
                                style: TextStyle(
                                  color:
                                      cubit.selectedVariantIndex == index
                                          ? Colors.white
                                          : Colors.black,
                                ),
                              ),
                              selectedColor: primaryColor,
                              selected: cubit.selectedVariantIndex == index,
                              showCheckmark: false,
                              onSelected: (value) {
                                if (value) {
                                  cubit.changeVariantIndex(index);
                                }
                              },
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ),

                // زرار إضافة للأوردر + الإجمالي
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orangeAccent,
                            padding: EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            final selectedIndex = cubit.selectedVariantIndex;
                            final selectedVariation = variations[selectedIndex];
                            final qty = cubit.quantities[selectedIndex];
                            final price =
                                double.tryParse(
                                  selectedVariation.price.toString(),
                                ) ??
                                0;
                            final total = price * qty;
                            final  userId = CacheHelper.getIntData(
                              key: 'userId',
                            );
                            final tokenCustomer = CacheHelper.getData2(key: 'token');
                            final itemId = int.parse(product.id.toString());
                            cubit.storeToCart(
                              customerId: userId,
                              itemId: itemId,
                              itemVariationId: selectedVariation.id!,
                              quantity: qty,
                              price: price,
                              total: total,
                              token: tokenCustomer,
                            );
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "إضافة للأوردر",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "الإجمالي: ${(double.tryParse(variations[cubit.selectedVariantIndex].price.toString()) ?? 0) * cubit.quantities[cubit.selectedVariantIndex]} ريال",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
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
