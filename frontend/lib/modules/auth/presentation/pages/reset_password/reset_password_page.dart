import 'package:flutter/material.dart' hide Banner;
import 'package:taxzilla_app/modules/auth/presentation/pages/reset_password/reset_password_form.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth < 799) {
            return const Row(
              children: <Widget>[
                Expanded(
                  child: ResetPasswordForm(),
                ),
              ],
            );
          }
          return const ResetPasswordForm();
        },
      ),
    );
  }
}
