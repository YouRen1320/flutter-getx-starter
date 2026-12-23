import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GetX 计数示例')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Obx(
            () => Center(
              child: FilledButton.icon(
                onPressed: controller.addCount,
                icon: const Icon(Icons.add),
                label: Text('点击计数 · ${controller.count.value}'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
