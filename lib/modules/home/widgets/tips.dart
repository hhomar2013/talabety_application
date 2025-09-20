import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/bloc/states.dart';
import 'package:mahgoubpos/modules/widgets/SctionTitle.dart';
import 'package:mahgoubpos/shared/components/constant.dart';
import 'package:status_view/status_view.dart';
import 'package:story_view/story_view.dart';

import 'storyWidget.dart';

class tipsScreen extends StatelessWidget {
  const tipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final StoryController _controller = StoryController();
    return  BlocConsumer<AppCubit,AppStates>
      (builder: (context, state) {
        var cubit = AppCubit.get(context);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            SectionTitleScreen(title: "لمحه عن"),
              SizedBox(height: 150,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: cubit.tips.length,
                  itemBuilder: (context, index) {
                    return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (cubit.tips.isNotEmpty) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => BlocProvider.value(
                                        value: AppCubit.get(context),
                                        child: StoryViewerScreen(
                                          controller: _controller ,
                                          supTip: cubit.tips[index]['sub_tips'],
                                        ),
                                      ),
                                    ),
                                  );
                                }
                              },
                              child:  StatusView(
                                radius: 40,
                                spacing: 15,
                                strokeWidth: 2,
                                indexOfSeenStatus: 0,
                                numberOfStatus: cubit.tips[index]['subTips_count'],
                                padding: 4,
                                centerImageUrl:cubit.getValidImageUrl(cubit.tips[index]['image']) ?? "",
                                seenColor: Colors.grey,
                                unSeenColor: Colors.red,
                              ),
                            ),
                            SizedBox(height: 10,),
                            Text("${cubit.tips[index]['title']}")
                          ],
                        )
                    );
                  },)
                ,)
            ],
          );
      }, listener: (context, state) {

      },);

  }
}
