import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/jobs/presentation/pages/widgets/create_job_layout.dart';

class CreateJobPage extends StatelessWidget {
  const CreateJobPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: 8.allPadding,
        child: const SingleChildScrollView(
          child: CreateJobLayout(
            showBackButton: true,
            showCloseButton: false,
          ),
        ),
      ),
    );
  }
}
