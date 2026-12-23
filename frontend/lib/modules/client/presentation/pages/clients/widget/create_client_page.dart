import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/create_client_card.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/create_enquiry_controller.dart';

class CreateClientWithBasicDetailsPage
    extends GetView<CreateEnquiryController> {
  const CreateClientWithBasicDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: 16.allPadding,
          child: CreateClientCard(agent: controller.selectedAgent?.value.id),
        ),
      ),
    );
  }
}

class CreateClientWithBasicDetailsDialog extends StatelessWidget {
  final String? agent;

  const CreateClientWithBasicDetailsDialog({
    super.key,
    this.agent,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        width: 600,
        child: SingleChildScrollView(
          padding: 16.allPadding,
          child: CreateClientCard(
            agent: agent,
          ),
        ),
      ),
    );
  }
}
