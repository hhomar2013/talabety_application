// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mahgoubpos/modules/bloc/cheef_cart_cubit.dart';
// import 'package:mahgoubpos/modules/bloc/cheef_cart_state.dart';
//
// class CheefCartScreen extends StatelessWidget {
//   const CheefCartScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<CheefCartCubit, CheefCartState>(
//       builder: (context, state) {
//         final cubit = CheefCartCubit.get(context);
//
//         return Directionality(
//           textDirection: TextDirection.rtl,
//           child: Scaffold(
//             appBar: AppBar(),
//             body: Padding(
//               padding: const EdgeInsets.all(11),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   Expanded(
//                     child: ListView.separated(
//                       itemBuilder: (context, index) {
//                         final item = cubit.Cart[index];
//                         return ListTile(title: Text('${item.name}'),
//                           subtitle: Text('${item.vName}'),
//
//
//                         );
//                       },
//                       separatorBuilder: (context, index) => Divider(),
//                       itemCount: cubit.Cart.length,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//       listener: (context, state) {},
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/modules/Carts/cheefCart/order_create_screen.dart';
import 'package:mahgoubpos/modules/bloc/OrderCreateCubit.dart';
import 'package:mahgoubpos/modules/bloc/cheef_cart_cubit.dart';
import 'package:mahgoubpos/modules/bloc/cheef_cart_state.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:mahgoubpos/shared/components/customInputText.dart';

class CheefCartScreen extends StatelessWidget {
  const CheefCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CheefCartCubit()..getCart(),
      child: BlocConsumer<CheefCartCubit, CheefCartState>(
        listener: (context, state) {},
        builder: (context, state) {
          final cubit = CheefCartCubit.get(context);

          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              appBar: AppBar(title: const Text('السلة')),
              body: Column(
                children: [
                  SizedBox(height: 20),
                  // 🟢 المنتجات
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: cubit.cart.length,
                      itemBuilder: (context, index) {
                        final item = cubit.cart[index];
                        return Dismissible(
                          key: ValueKey("item-${item.id}"),
                          direction: DismissDirection.horizontal,
                          onDismissed: (direction) {
                            cubit.removeItem(item.id);
                            cubit.deleteCartItem(item.id);
                          },
                          child: Card(
                            elevation: 1,
                            color: Colors.blueGrey.shade50,
                            shadowColor: Colors.black,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  // Expanded info (name + variant)
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.name,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item.vName,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Quantity controls
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(
                                          item.quantity == 1
                                              ? Icons.delete_outline_rounded
                                              : Icons.remove_circle,
                                          color: Colors.red,
                                        ),
                                        onPressed: () {
                                          if (item.quantity > 1) {
                                            cubit.updateQuantityOnServer(
                                              item.id,
                                              item.quantity - 1,
                                            );
                                          } else {
                                            cubit.deleteCartItem(item.id);
                                            cubit.removeItem(item.id);
                                          }
                                        },
                                      ),
                                      Text(
                                        "${item.quantity}",
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      IconButton(
                                        icon: const Icon(
                                          Icons.add_circle,
                                          color: Colors.green,
                                        ),
                                        onPressed: () {
                                          cubit.updateQuantityOnServer(
                                            item.id,
                                            item.quantity + 1,
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      // color: Colors.blue.shade50,
                      color: Colors.orangeAccent.shade100,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 5,
                          offset: Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "الإجمالي الكلي:",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "${cubit.getTotalPrice()} ريال ",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 25),
                        SizedBox(
                          height: 50,
                          width: double.maxFinite,
                          child:
                          cubit.cart.length != 0
                              ? FilledButton(
                            onPressed: () {
                              cubit.saveCheefOrder(cubit.cart).then((onValue){
                                // navigateTo(context, BlocProvider.value(value: OrderCreateCubit.get(context),child: OrderCreateScreen() ,));
                              });
                            },
                            child: const Row(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Text("متابعه الطلب"),
                                SizedBox(width: 5),
                                Icon(Icons.shopping_cart),
                              ],
                            ),
                          )
                              : Container(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
