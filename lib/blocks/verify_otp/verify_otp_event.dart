abstract class VerifyOtpEvent {}

class OtpVerifyEvent extends VerifyOtpEvent {
  final String phone;
  final String otp;

  OtpVerifyEvent(this.phone, this.otp);
}
