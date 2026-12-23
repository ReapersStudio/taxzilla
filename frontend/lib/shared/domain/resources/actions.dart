import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';

//TODO: Change Icon Data
enum Actions {
  enquiry(id: AppRoutes.newEnquiry, name: 'Enquiry', icon: 'app_logo_cropped'),
  employee(
      id: AppRoutes.newEmployee, name: 'Employee', icon: 'app_logo_cropped'),
  service(id: AppRoutes.newService, name: 'Service', icon: 'app_logo_cropped');

  const Actions({
    required this.id,
    required this.name,
    required this.icon,
  });

  final String id;
  final String name;
  final String icon;
}
