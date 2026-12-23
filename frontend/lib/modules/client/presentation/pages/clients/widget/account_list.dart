import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/profile_picture.dart';

class AccountList extends StatelessWidget {
  final List<Account> accounts;
  final ScrollPhysics? physics;
  final Function(String id) onTapAccount;

  const AccountList({
    super.key,
    required this.accounts,
    required this.onTapAccount,
    this.physics,
  });

  @override
  Widget build(BuildContext context) {
    return accounts.isEmpty
        ? SingleChildScrollView(
            child: Center(
              child: NoContentMessage(
                title: TrConstants.noAccountFound.tr,
                image: AppAssets.empty,
                showBackButton: false,
              ),
            ),
          )
        : ListView.builder(
            itemCount: accounts.length,
            physics: physics,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () => onTapAccount(accounts[index].id),
                overlayColor: const WidgetStatePropertyAll(Colors.transparent),
                child: Card(
                  child: Padding(
                    padding: 8.allPadding,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ProfilePicture(
                          image: accounts[index].picture,
                          radius: 20,
                        ),
                        8.hspace,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                accounts[index].name ?? '',
                                style: Get.theme.textTheme.titleMedium,
                              ),
                              4.vspace,
                              Text(accounts[index].primaryEmail ?? ''),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
  }
}
