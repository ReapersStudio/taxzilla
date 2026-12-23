enum UserTypes {
  employee(name: 'Employee' , id: 'employee'),
  agent(name: 'Agent' , id: 'agent'),
  client(name: 'Client' , id : 'client');

  const UserTypes({
    required this.name,
    required this.id,
  });

  final String name;
  final String id;
}