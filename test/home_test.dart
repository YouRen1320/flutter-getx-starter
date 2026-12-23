import 'package:flutter/widgets.dart';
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

  testWidgets('窄屏大字号下仍可点击，旋转和放宽窗口时保留计数', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    var count = 0;
    for (final size in const [
      Size(320, 568),
      Size(568, 320),
      Size(1280, 800),
    ]) {
      tester.view.physicalSize = size;
      await tester.pumpAndSettle();
      final button = find.text('点击计数 · $count');
      expect(button.hitTestable(), findsOneWidget);
      await tester.tap(button);
      await tester.pumpAndSettle();
      count++;
      expect(find.text('点击计数 · $count'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
  });
}
