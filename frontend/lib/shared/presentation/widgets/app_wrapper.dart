import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/widgets/auth_wrapper.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/connectivity_wrapper.dart';

class AppWrapper extends StatelessWidget {
  final Widget child;

  const AppWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return ConnectivityWrapper(
      child: AuthWrapper(child: child),
    );
  }
}
