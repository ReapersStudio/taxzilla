import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/create_employee_card.dart';

class CreateEmployeePage extends StatelessWidget {
  const CreateEmployeePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: 16.allPadding,
          child: const CreateEmployeeCard(
            showCloseButton: false,
          ),
        ),
      ),
    );
  }
}
