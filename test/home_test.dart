import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_template/app/app.dart';
import 'package:flutter_ui_template/app/modules/home/controllers/home_controller.dart';
import 'package:get/get.dart';

void main() {
  tearDown(() => Get.reset());

  testWidgets('首页通过路由注入控制器，点击后计数刷新', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(Get.isRegistered<HomeController>(), isTrue);
    expect(find.text('点击计数 · 0'), findsOneWidget);
    await tester.tap(find.text('点击计数 · 0'));
    await tester.pumpAndSettle();
    expect(find.text('点击计数 · 1'), findsOneWidget);
    expect(find.text('点击计数 · 0'), findsNothing);
  });
}
