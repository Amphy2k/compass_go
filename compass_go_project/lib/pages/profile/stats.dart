import 'package:flutter/material.dart';

import 'package:compass_go_project/widgets/header_bar.dart';
import 'package:compass_go_project/widgets/back_button.dart';

class ProfileStatsPage extends StatelessWidget {
  const ProfileStatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [],
              ),
            ),
          ),

          const HeaderBar(title: "*User* Stats"),

          const MyBackButton(),
        ],
      ),
    );
  }
}
