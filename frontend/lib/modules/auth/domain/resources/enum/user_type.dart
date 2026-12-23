import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';

enum UserType {
  employee(
    name: 'Employee',
    id: 'employee',
    image: AppAssets.employeeAvatar,
    message: 'Internal company employee',
  ),
  jobSeeker(
    name: 'Job Seekers',
    id: 'jobSeeker',
    image: AppAssets.jobSeekerAvatar,
    message: 'Individual looking for employment opportunities',
  ),
  vendor(
    name: 'Vendor',
    id: 'vendor',
    image: AppAssets.vendorAvatar,
    message: 'External supplier of goods or services',
  ),
  client(
    name: 'Client',
    id: 'client',
    image: AppAssets.clientAvatar,
    message: 'Individual or Organization using the service',
  ),
  agent(
    name: 'Agent',
    id: 'agent',
    image: AppAssets.agentAvatar,
    message: 'External business partner who refers clients',
  ),
  staff(
    name: 'Staff',
    id: 'staff',
    image: AppAssets.userAvatar,
    message: 'Internal staff member with limited access',
  );

  const UserType({
    required this.id,
    required this.name,
    required this.image,
    required this.message,
  });

  final String name;
  final String id;
  final String image;
  final String message;
}

extension UserTypeConvertor on String? {
  UserType? get toUserType => this == null
      ? null
      : UserType.values.firstWhereOrNull((e) => e.id == this);
}
