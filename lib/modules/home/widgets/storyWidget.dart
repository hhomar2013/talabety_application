import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:mahgoubpos/modules/bloc/cubit.dart';
import 'package:mahgoubpos/modules/bloc/states.dart';
import 'package:story_view/controller/story_controller.dart';
import 'package:story_view/widgets/story_view.dart';

class StoryViewerScreen extends StatelessWidget {
  final StoryController controller;
  final List<dynamic> supTip;

  const StoryViewerScreen({
    required this.controller,
    required this.supTip,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      builder: (context, state) {
        List<StoryItem> stories = supTip.map<StoryItem>((sub) {
          if (sub['type'] == 'text') {
            return StoryItem.text(
              title: sub['content'],
              backgroundColor: HexColor(sub['hex_color']['background']),
            );
          } else if (sub['type'] == 'file') {
            return   StoryItem.inlineImage(
              url:
              "https://image.ibb.co/cU4WGx/Omotuo-Groundnut-Soup-braperucci-com-1.jpg",
              controller: controller,
              caption: Text(
                "Omotuo & Nkatekwan; You will love this meal if taken as supper.",
                style: TextStyle(
                  color: Colors.white,
                  backgroundColor: Colors.black54,
                  fontSize: 17,
                ),
              ),
            );
          } else {
            return StoryItem.text(
              title: 'نوع غير مدعوم',
              backgroundColor: Colors.grey,
            );
          }
        }).toList();

        return Scaffold(
          body: Stack(
            children: [
              StoryView(
                storyItems: stories,
                controller: controller,
                onComplete: () => Navigator.pop(context),
                repeat: false,
              ),
              Positioned(
                top: 65,
                left: 10,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () {
                    Navigator.pop(context);
                  },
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
