import 'package:taxzilla_app/modules/home/data/model/response/create_user_response.dart';
import 'package:taxzilla_app/modules/home/domain/repositories/users_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/request/create_user_request.dart';

class CreateUserUsecase {
  final UsersRepository _usersRepository;

  final String firstName;
  final String? middleName;
  final String? lastName;
  final String? email;
  final String? referredBy;
  final int number;
  final int countryCode;
  final bool? isPrimary;
  final bool? isWhatsApp;

  CreateUserUsecase(
    this._usersRepository, {
    required this.firstName,
    this.middleName,
    this.lastName,
    this.email,
    this.referredBy,
    required this.number,
    required this.countryCode,
    this.isPrimary,
    this.isWhatsApp,
  });

  Future<DataResponse<CreateUserResponse>> call() async {
    final CreateUserRequest request = CreateUserRequest(
      email: email,
      referredBy: referredBy,
      name: Name(
        first: firstName,
        middle: middleName,
        last: lastName,
      ),
      contactNumber: ContactNumber(
        countryCode: countryCode,
        number: number,
        isPrimary: isPrimary,
        isWhatsApp: isWhatsApp,
      ),
    );

    return await _usersRepository.createUser(request: request);
  }
}
