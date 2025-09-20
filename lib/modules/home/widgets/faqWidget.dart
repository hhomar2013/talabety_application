import 'package:disclosure/disclosure.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/bloc/states.dart';
import 'package:mahgoubpos/modules/widgets/SctionTitle.dart';
import 'package:mahgoubpos/shared/util/size_config.dart';

class FaqWidget extends StatelessWidget {
  const FaqWidget({super.key});


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      builder: (context, state) {
        AppCubit cubit = AppCubit.get(context);
        if (cubit.faqs.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const SectionTitleScreen(title: "الأسئلة المتكررة"),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: cubit.faqs.length,
                  shrinkWrap: true, // مهم علشان ياخد بس المساحة اللي محتاجها
                  physics: const NeverScrollableScrollPhysics(), // يمنع التمرير الداخلي
                  itemBuilder: (context, index) {
                    return Disclosure(
                      key: ValueKey("inddisclosureex-$index"),
                      wrapper: (state, child) {
                        return Card.outlined(
                          clipBehavior: Clip.antiAlias,
                          margin: const EdgeInsets.symmetric(vertical: 4.0),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: Colors.black26,
                              width: state.closed ? 1 : 2,
                            ),
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: child,
                        );
                      },
                      header: DisclosureButton(
                        child: ListTile(
                          title: Text(
                            cubit.faqs[index]['question'] ?? 'No question',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 11,
                              color: Colors.blueAccent,
                            ),
                          ),
                          trailing: const DisclosureIcon(),
                        ),
                      ),
                      divider: const Divider(height: 1),
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Text(
                          cubit.faqs[index]['answer'] ?? 'No answer available',
                          style: const TextStyle(
                            color: Colors.black54,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              // هنا تقدر تضيف أي عناصر تانية تحت الـ FAQ
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(builder: (context) => const AllFaqScreen()),
                  // );
                },
                child: const Text(
                  "عرض كل الأسئلة",
                  style: TextStyle(color: Colors.blue, fontSize: 12),
                ),
              ),
            ],
          ),
        );
      },
      listener: (context, state) {},
    );
  }

}
