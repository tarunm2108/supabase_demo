import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_demo/src/widgets/app_bar_widget.dart';
import 'package:supabase_demo/src/widgets/app_scaffold.dart';

import 'home_logic.dart';

class HomePage extends GetView<HomeLogic> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBarWidget(
        title: 'Home',
        actions: [
          IconButton(
            onPressed: () {
              controller.onLogoutTap();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(),
      floatingAction: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),
    );
  }
}
