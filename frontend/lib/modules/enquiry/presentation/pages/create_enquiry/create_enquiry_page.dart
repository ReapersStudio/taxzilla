import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/pages/create_enquiry/create_enquiry_card.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';

class CreateEnquiryPage extends StatelessWidget {
  const CreateEnquiryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: SingleChildScrollView(
          padding: 16.allPadding,
          child: const CreateEnquiryCard(
            showCloseButton: false,
            showBackButton: true,
          ),
        ),
      ),
    );
  }
}
