enum CreateEnquiryType {
  direct(name: 'Direct'),
  agent(name: 'Agent');

  const CreateEnquiryType({required this.name});

  final String name;
}
