import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/models/UserModel.dart';
import 'package:mahgoubpos/modules/bloc/customer_cubit.dart';
import 'package:toastification/toastification.dart';


class CustomerProfileScreen extends StatelessWidget {
  const CustomerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    CustomerCubit.get(context).getCustomerData();

    return Scaffold(
      appBar: AppBar(
        title: Text("الملف الشخصي"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await CustomerCubit.get(context).logout(context);
            },
          ),
        ],
      ),
      body: BlocBuilder<CustomerCubit, CustomerState>(
        builder: (context, state) {
          if (state is CustomerLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is CustomerLoaded) {
            final CustomerModel customer = state.customer;

            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    child: Icon(Icons.person, size: 40),
                  ),
                  SizedBox(height: 16),
                  ProfileField(label: "الاسم", value: customer.name),
                  ProfileField(label: "البريد", value: customer.email),
                  ProfileField(label: "الهاتف", value: customer.phone ?? "غير متوفر"),
                  ProfileField(label: "العنوان", value: customer.location ?? "غير متوفر"),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/edit-profile');
                    },
                    child: Text("تعديل البيانات"),
                  )
                ],
              ),
            );
          } else if (state is CustomerError) {
            return Center(child: Text(state.message));
          } else {
            return Container();
          }
        },
      ),
    );
  }
}

class ProfileField extends StatelessWidget {
  final String label;
  final String value;

  const ProfileField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text("$label: ", style: TextStyle(fontWeight: FontWeight.bold)),
            Expanded(child: Text(value)),
          ],
        ),
        Divider(),
      ],
    );
  }
}
