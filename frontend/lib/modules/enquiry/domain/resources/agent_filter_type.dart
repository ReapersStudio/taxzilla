import 'package:get/get.dart';

enum AgentFilterType {
  direct(name: 'Direct', id: 'taxzilla'),
  agent(name: 'Agent', id: 'agent');

  const AgentFilterType({required this.name, required this.id});

  final String id;
  final String name;
}

extension AgentFilterTypeConvertor on String? {
  AgentFilterType? get toAgentFilterType =>
      AgentFilterType.values.firstWhereOrNull((e) => e.id == this);
}
