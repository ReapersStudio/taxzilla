import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:uicons/uicons.dart';

enum AccountType {
  business(name: 'Business', id: 'business'),
  individual(name: 'Individual', id: 'individual');

  const AccountType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension AccountTypeConverter on String {
  AccountType? toAccountType() =>
      AccountType.values.firstWhereOrNull((e) => e.id == toLowerCase());

  IconData? toAccountTypeIcon() => toAccountType() == AccountType.business
      ? UIcons.regularRounded.building
      : UIcons.regularRounded.user;
}
