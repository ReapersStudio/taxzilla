import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/agents/widget/create_agent_card.dart';

class CreateAgentPage extends StatelessWidget {
  const CreateAgentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: 16.allPadding,
          child: const CreateAgentCard(showBackButton: true),
        ),
      ),
    );
  }
}

class CreateAgentDialog extends StatelessWidget {
  const CreateAgentDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        width: 600,
        child: SingleChildScrollView(
          child: Padding(
            padding: 16.allPadding,
            child: const CreateAgentCard(
              showCloseButton: true,
              isFromDialog: true,
            ),
          ),
        ),
      ),
    );
  }
}
