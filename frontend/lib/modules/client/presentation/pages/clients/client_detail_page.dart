import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/client_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/client_detail_card.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';

class ClientDetailPage extends GetView<ClientController> {
  const ClientDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        key: controller.scaffoldKey,
        body: GlassmorphicBody(
          child: controller.isFetchingClient.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : SingleChildScrollView(
                  padding: 8.allPadding,
                  child: const ClientDetailCard(),
                ),
        ),
      ),
    );
  }
}
