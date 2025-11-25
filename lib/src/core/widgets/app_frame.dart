import 'package:flutter/material.dart';
import 'package:big_mat_dispatch/src/core/constants/app_colors.dart';

class AppFrame extends StatelessWidget {
  final Widget child;
  final String? title;
  final List<Widget>? actions;
  final Widget? floatingActionButton;
  final EdgeInsets? padding;
  
  const AppFrame({
    super.key,
    required this.child,
    this.title,
    this.actions,
    this.floatingActionButton,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: title != null
          ? AppBar(
              title: Text(title!),
              backgroundColor: AppColors.darkSurface,
              actions: actions,
            )
          : null,
      body: SafeArea(
        child: padding != null
            ? Padding(padding: padding!, child: child)
            : child,
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}

