enum Status {
  success,
  failure,
  permissionDenied,
  conflict,
  none;

  factory Status.fromString(String? name) {
    switch (name) {
      case 'success':
        return Status.success;
      case 'failure':
        return Status.failure;
      default:
        return Status.none;
    }
  }
}

extension StatusExtension on Status? {
  bool get isSuccess => this == Status.success;
  bool get isNotSuccess => this != Status.success;
  bool get isFailure => this == Status.failure;
  bool get isPermissionDenied => this == Status.permissionDenied;
  bool get isConflict => this == Status.conflict;
}

extension StatusHttpCodeExtension on int? {
  bool get isSuccess {
    return this == null ? false : this! > 199 && this! < 300;
  }

  Status toStatus() => this == null
      ? Status.none
      : isSuccess
          ? Status.success
          : this == 403
              ? Status.permissionDenied
              : this == 409
                  ? Status.conflict
                  : Status.failure;
}
