enum LoginType {
  password(name: 'Login with Password'),
  otp(name: 'Login with OTP'),
  confirmOtp(name: 'Confirm OTP');

  const LoginType({required this.name});

  final String name;
}
