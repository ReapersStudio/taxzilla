import 'package:flutter/material.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/login_type.dart';

class LoginOptionCard extends StatelessWidget {
  final LoginType loginType;
  final void Function(Set<LoginType> value) onChanged;

  const LoginOptionCard({
    super.key,
    required this.loginType,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SegmentedButton<LoginType>(
        segments: LoginType.values
            .where((e) => e != LoginType.confirmOtp)
            .map(
              (e) => ButtonSegment<LoginType>(
                value: e,
                label: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(
                    e.name,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            )
            .toList(),
        selected: <LoginType>{loginType},
        showSelectedIcon: false,
        onSelectionChanged: onChanged,
      ),
    );
  }
}
