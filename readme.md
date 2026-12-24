# Flutter 应用起步模板

基于 Flutter + GetX + Dio 的项目模板

## 使用状态

这是用于新项目起步的轻量模板，包含示例 Home 模块、路由、依赖注入与网络封装。`lib/app/core/constants/api_constants.dart` 中的 `https://example.com/api` 是占位地址，接入真实接口前请替换并检查数据模型。

当前模板要求 Flutter 3.47 及以上、Dart 3.13 至 4.0 之前的版本。已在 Flutter 3.50.4 上通过静态分析、首页组件测试和 Web 生产构建，并在 Chrome 中验证计数交互。Android 和 iOS 真机仍需单独验收。

## 第一次运行

安装依赖后执行 `flutter run`，点击首页的「点击计数 · 0」。数字应更新为 1。这个例子不需要启动后端。

- [路由配置](lib/app/routes/app_pages.dart)为首页注册绑定，[HomeBinding](lib/app/modules/home/bindings/home_binding.dart)按需创建控制器。
- [首页](lib/app/modules/home/views/home_view.dart)使用 `Obx` 订阅计数。修改 [HomeController](lib/app/modules/home/controllers/home_controller.dart) 中的状态即可刷新按钮。
- [应用入口](lib/app/app.dart)保留 GetX 4 的导航，在 `builder` 中应用独立 `material_ui` 包的主题，并注册对应的本地化委托。这样可以避免把新主题传给仍使用旧 Material 类型的参数。
- [组件测试](test/home_test.dart)从应用入口启动，验证路由注入与点击结果。

## 验证不同窗口尺寸

运行 `flutter test test/home_test.dart`。第二个测试把字号放大到两倍，从 320 × 568 竖屏切到 568 × 320 横屏，再扩大到 1280 × 800。每次调整窗口后点击一次，计数应依次变为 1、2、3。这个检查可以发现按钮被遮挡或布局变化后计数重置的问题。

要在浏览器中试用，执行 `flutter run -d chrome`。构建静态站点时执行 `flutter build web --release --no-web-resources-cdn`，再用 HTTP 服务打开 `build/web/`。

## 构建 Android 调试包

Android 工程采用 Flutter 3.50.4 模板的 Gradle 9.5.0、Android Gradle Plugin 9.3.1 和 Kotlin 2.4.20，持续集成使用 JDK 17。安装 Android SDK 后，运行 `flutter doctor -v` 检查 Flutter 实际使用的 Java 版本。如需与持续集成保持一致，先把 `JAVA_HOME` 设为 JDK 17 安装目录，再运行 `flutter config --jdk-dir="$JAVA_HOME"`。这项设置会影响同一用户的其他 Flutter 项目。

运行 `flutter build apk --debug`，生成文件位于 `build/app/outputs/flutter-apk/app-debug.apk`。调试包只用于本地验证，发布前还需配置应用标识和正式签名。

## 技术栈

- Flutter
- GetX（路由、依赖注入、状态管理）
- Dio（HTTP 请求）

## 目录结构

```text
flutter-getx-starter/
├─ lib/
│  ├─ main.dart                   # 应用入口
│  └─ app/
│     ├─ app.dart                 # GetMaterialApp 配置
│     ├─ bindings/
│     │  └─ initial_binding.dart  # 全局依赖绑定
│     ├─ core/
│     │  ├─ constants/
│     │  │  └─ api_constants.dart # API 常量与网络超时配置
│     │  └─ theme/
│     │     └─ app_theme.dart     # 全局主题
│     ├─ data/
│     │  └─ models/
│     │     └─ home_model.dart    # 示例实体
│     ├─ modules/
│     │  └─ home/
│     │     ├─ views/
│     │     │  └─ home_view.dart
│     │     ├─ controllers/
│     │     │  └─ home_controller.dart
│     │     └─ bindings/
│     │        └─ home_binding.dart
│     ├─ routes/
│     │  ├─ app_pages.dart        # 路由页面配置
│     │  └─ app_routes.dart       # 路由常量
│     ├─ services/
│     │  └─ app_service.dart      # 全局服务示例
│     └─ utils/
│        └─ http.dart             # Dio 封装
├─ test/
│  └─ home_test.dart              # 路由与计数交互
├─ pubspec.yaml                   # 项目依赖声明
└─ readme.md
```

## 模板特点

- 目录结构清晰，适合中小型项目起步
- 全局依赖与模块依赖分离
- 提供一个最小 Home 模块示例
- 包含基础主题、路由和网络封装
- 保持轻量，不预置业务逻辑

## 已生成的模板内容

- GetX 启动链路
- `InitialBinding` 全局注入
- `AppPages` / `AppRoutes` 命名路由
- Dio 基础封装
- Home 模块示例
- 首页计数交互与组件测试

常用命令：

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
