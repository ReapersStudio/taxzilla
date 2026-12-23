import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';
import 'package:uicons/uicons.dart';

class ExistingUsersCard extends StatelessWidget {
  final String error;
  final String message;
  final List<User> users;
  final User? selectedUser;
  final Function() closeDialog;
  final Function(User user)? onSelectUser;

  const ExistingUsersCard({
    super.key,
    required this.error,
    required this.message,
    required this.users,
    required this.closeDialog,
    this.selectedUser,
    this.onSelectUser,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        maxWidth: 500,
        maxHeight: 300,
      ),
      width: 500,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          8.vspace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  error,
                  textAlign: TextAlign.center,
                  style: context.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              IconButton(
                onPressed: closeDialog,
                icon: Icon(
                  UIcons.regularRounded.cross,
                  size: 16,
                ),
              ),
            ],
          ),
          16.vspace,
          Text(
            message,
            overflow: TextOverflow.ellipsis,
          ),
          16.vspace,
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: InkWell(
                    onTap: onSelectUser == null
                        ? () {}
                        : () => onSelectUser!(users[index]),
                    borderRadius: 16.allCircularBorderRadius,
                    child: Container(
                      padding: 8.allPadding,
                      constraints: const BoxConstraints(
                        maxWidth: 300,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: 16.allCircularBorderRadius,
                        color: selectedUser == users[index]
                            ? AppColors.primaryColor
                            : null,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ProfilePicture.small(
                            image: users[index].profilePicture ??
                                AppAssets.userAvatar,
                          ),
                          16.hspace,
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  users[index].name?.fullName ?? '',
                                  style: Get.theme.textTheme.titleMedium,
                                ),
                                4.vspace,
                                if (users[index].email.isNotNullOrEmpty) ...[
                                  Text(users[index].email!),
                                  4.vspace,
                                ],
                                if (users[index].contactNumber?.number != null)
                                  Text(
                                      '+${users[index].contactNumber?.countryCode} ${users[index].contactNumber?.number}'),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
