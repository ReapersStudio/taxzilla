import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/domain/entities/document.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';

class Folder extends StatelessWidget {
  final Document document;

  const Folder({
    super.key,
    required this.document,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: 16.allPadding,
          height: 80,
          width: 112,
          decoration: BoxDecoration(
            borderRadius: 8.circularBorderRadius,
            color: AppColors.secondaryColor,
          ),
        ),
        Padding(
          padding: 8.0.allPadding,
          child: ClipPath(
            clipper: FolderClipper(),
            child: Container(
              height: 96,
              width: 124,
              decoration: BoxDecoration(
                  borderRadius: 20.circularBorderRadius,
                  color: Get.theme.primaryColor),
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: 8.allPadding,
                      child: Text(
                        document.description ?? '',
                        style: Get.theme.textTheme.labelMedium,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class FolderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(size.width / 2 + 10, 0);
    path.quadraticBezierTo(size.width / 2 + 18, 2, size.width / 2 + 18, 8);

    path.quadraticBezierTo(size.width / 2 + 18, 16, size.width / 2 + 26, 16);
    path.lineTo(size.width - 8, 16);

    path.quadraticBezierTo(size.width, 18, size.width, 24);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
