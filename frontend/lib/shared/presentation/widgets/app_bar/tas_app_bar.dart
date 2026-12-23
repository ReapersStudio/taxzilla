import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class TASAppBar extends StatelessWidget {
  final String title;

  const TASAppBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style:
                Get.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
