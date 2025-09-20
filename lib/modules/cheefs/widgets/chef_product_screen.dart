import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/modules/bloc/cheef_cubit.dart';
import 'package:mahgoubpos/modules/bloc/cheef_state.dart';
import 'package:mahgoubpos/modules/cheefs/widgets/chef_product_details.dart';
import 'package:mahgoubpos/modules/widgets/SctionTitle.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';


class ChefProductScreen extends StatelessWidget {
  Map<dynamic,dynamic>? chifInfo;

  ChefProductScreen(this.chifInfo,{super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: BlocConsumer<cheefCubit,CheefState>(
        builder: (context, state) {
          var cubit = cheefCubit.get(context);
          final filteredProducts = cubit.selectedCategoryId == 0
              ? cubit.products
              : cubit.products
              .where((p) => p.sectionId == cubit.selectedCategoryId)
              .toList();

          if (cubit.selectedCategoryId == null) {
            cubit.cheefID = chifInfo?['id'];
            cubit.changeSelectedCategory(0);
          }

          return Scaffold(
            appBar: AppBar(
              title: Text(
                "${chifInfo?['nameAr']}",
                style: TextStyle(
                  color: primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              leading: Icon(PhosphorIcons.shoppingCartSimple(PhosphorIconsStyle.bold)),
                actions: [
                  IconButton(onPressed: ()=>  Navigator.pop(context), icon: Icon(Icons.arrow_forward))
                ],
              backgroundColor: Colors.white,
              elevation: 0,
              iconTheme: IconThemeData(color: primaryColor),
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionTitleScreen(title: "القائمة"),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 50,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: cubit.Categories_list.length + 1,
                        itemBuilder: (context, index) {
                          bool isSelected =
                              (index == 0 && cubit.selectedCategoryId == 0) ||
                                  (index > 0 &&
                                      cubit.selectedCategoryId ==
                                          cubit.Categories_list[index - 1].id);

                          if (index == 0) {
                            return GestureDetector(
                              onTap: () {
                                cubit.cheefID = chifInfo?['id'];
                                cubit.changeSelectedCategory(0);
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: Colors.black12),
                                    color: isSelected
                                        ? primaryColor.withOpacity(0.2)
                                        : Colors.white,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.grid_view, size: 24, color: Colors.black),
                                        const SizedBox(width: 8),
                                        Text(
                                          "كل الأقسام",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                            color: isSelected ? primaryColor : Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          } else {
                            final category = cubit.Categories_list[index - 1];
                            return GestureDetector(
                              onTap: () {
                                cubit.cheefID = chifInfo?['id'];
                                cubit.changeSelectedCategory(category.id);
                                late List<dynamic> productDetails = cubit.products;
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: Colors.black12),
                                    color: isSelected
                                        ? primaryColor.withOpacity(0.2)
                                        : Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.2),
                                        spreadRadius: 1,
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    child: Row(
                                      children: [
                                        CachedNetworkImage(
                                          imageUrl: (category.image ?? '').isEmpty
                                              ? 'https://via.placeholder.com/150'
                                              : category.image!,
                                          height: 30,
                                          width: 30,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) => const SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(strokeWidth: 2),
                                          ),
                                          errorWidget: (context, url, error) =>
                                          const Icon(Icons.error),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          "${category.nameAr}",
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: isSelected ? primaryColor : Colors.black,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.only(top: 8),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.7,
                        ),
                        itemCount: cubit.products.length,
                        itemBuilder: (context, index) {
                          final product = cubit.products[index];

                          return InkWell(
                            onTap: () {
                              cubit.selectedVariantIndex ==0;
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (BuildContext context) => BlocProvider(
                                    create: (_)=> cheefCubit()..loadProduct(product),
                                    child: ChefProductDetails(product: product),
                                  ),
                                ),
                              );
                            },
                            child: Card(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15)),
                              elevation: 3,
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: CachedNetworkImage(
                                        imageUrl: product.image ?? '',
                                        height: 120,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                        const Center(child: CircularProgressIndicator()),
                                        errorWidget: (context, url, error) =>
                                        const Icon(Icons.error),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      product.nameAr,
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "${product.variations[0].price}",
                                      style: const TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    const Spacer(),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: CircleAvatar(
                                        radius: 20,
                                        backgroundColor: orangeColor,
                                        child: IconButton(
                                          icon: const Icon(Icons.add,
                                              color: Colors.white, size: 18),
                                          onPressed: () {
                                            cubit.selectedVariantIndex ==0;
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (BuildContext context) => BlocProvider(
                                                  create: (_)=> cheefCubit()..loadProduct(product),
                                                  child: ChefProductDetails(product: product),
                                                ),
                                              ),
                                            );


                                          },
                                        ),
                                      ),
                                    ),

                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        },
        listener: (context, state) {
        },
      ),
    );
  }
}


