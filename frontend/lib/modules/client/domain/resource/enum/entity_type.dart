import 'package:get/get.dart';

enum EntityType {
  individual(name: 'Individual', id: 'individual'),
  foreignCompany(name: 'Foreign Company', id: 'foreignCompany'),
  llp(name: 'LLP', id: 'llp'),
  nbfc(name: 'NBFC', id: 'nbfc'),
  nidhiCompany(name: 'Nidhi Company', id: 'nidhiCompany'),
  opc(name: 'One Person Company', id: 'opc'),
  partnership(name: 'Partnership', id: 'partnership'),
  publicLimited(name: 'Public Limited', id: 'publicLimited'),
  privateLimited(name: 'Private Limited', id: 'privateLimited'),
  producer(name: 'Producer', id: 'producer'),
  section8(name: 'Section 8', id: 'section8'),
  soleProprietorship(
      name: 'Sole Proprietorship Firm', id: 'soleProprietorship'),
  society(name: 'Society', id: 'society'),
  trust(name: 'Trust', id: 'trust'),
  unregistered(name: 'Unregistered', id: 'unregistered');

  const EntityType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension EntityTypeConverter on String {
  EntityType? toEntityType() =>
      EntityType.values.firstWhereOrNull((e) => e.id == this);
}
