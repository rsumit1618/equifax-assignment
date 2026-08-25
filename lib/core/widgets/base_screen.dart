import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';

export 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class BaseStatelessScreen extends ConsumerWidget {
  const BaseStatelessScreen({super.key});

  PreferredSizeWidget? buildAppBar(BuildContext context, WidgetRef ref) => null;
  Widget buildBody(BuildContext context, WidgetRef ref);
  Widget? buildBottomNavigationBar(BuildContext context, WidgetRef ref) => null;
  Color? get backgroundColor => AppColors.background;
  bool get useSafeArea => true;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appBarWidget = buildAppBar(context, ref);
    final bodyWidget = buildBody(context, ref);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: appBarWidget != null ? AppColors.primary : Colors.transparent,
        statusBarIconBrightness: appBarWidget != null ? Brightness.light : Brightness.dark,
        statusBarBrightness: appBarWidget != null ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        appBar: appBarWidget,
        backgroundColor: backgroundColor,
        body: useSafeArea ? SafeArea(child: bodyWidget) : bodyWidget,
        bottomNavigationBar: buildBottomNavigationBar(context, ref),
      ),
    );
  }
}

abstract class BaseStatefulScreen extends ConsumerStatefulWidget {
  const BaseStatefulScreen({super.key});
}

abstract class BaseScreenState<T extends BaseStatefulScreen> extends ConsumerState<T> {
  PreferredSizeWidget? buildAppBar(BuildContext context) => null;
  Widget buildBody(BuildContext context);
  Widget? buildBottomNavigationBar(BuildContext context) => null;
  Color? get backgroundColor => AppColors.background;
  bool get useSafeArea => true;

  @override
  Widget build(BuildContext context) {
    final appBarWidget = buildAppBar(context);
    final bodyWidget = buildBody(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: appBarWidget != null ? AppColors.primary : Colors.transparent,
        statusBarIconBrightness: appBarWidget != null ? Brightness.light : Brightness.dark,
        statusBarBrightness: appBarWidget != null ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        appBar: appBarWidget,
        backgroundColor: backgroundColor,
        body: useSafeArea ? SafeArea(child: bodyWidget) : bodyWidget,
        bottomNavigationBar: buildBottomNavigationBar(context),
      ),
    );
  }
}
