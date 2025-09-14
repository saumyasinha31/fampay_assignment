import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../controllers/contextual_cards_controller.dart';

import '../../models/card_group_api_response.dart';
import '../widgets/dynamic_card_type_handler.dart';

class ContextualCardScreen extends StatelessWidget {
  const ContextualCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FampayController controller = Get.put(FampayController());

    return Scaffold(
        appBar: AppBar( //appbar
          title: SvgPicture.asset(
            'assets/svg/fampaylogo.svg',
            height: 23,
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
        ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.groups.isEmpty) {
          return RefreshIndicator(
            onRefresh: controller.fetchGroups,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 200),
                Center(child: Text("No cards available")),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchGroups,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: controller.groups.length,
            itemBuilder: (context, index) {
              final HcGroup group = controller.groups[index];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: DynamicCardTypeHandler.buildGroup(group), //it is brain of code
              );
            },
          ),
        );
      }),
    );
  }
}
