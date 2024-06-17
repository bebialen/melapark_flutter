
abstract class RemoteUpdatePhoneNumberEvent{}

class UpdatePhoneNumberEvent extends RemoteUpdatePhoneNumberEvent {
  UpdatePhoneNumberEvent();
}

class OnChangePhoneNumber extends RemoteUpdatePhoneNumberEvent {
  String? phoneNumber;
  OnChangePhoneNumber(this.phoneNumber);
}

class OnChangeOtp extends RemoteUpdatePhoneNumberEvent {
  String? otp;
  OnChangeOtp(this.otp);
}



