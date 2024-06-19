
abstract class RemoteSendOtpEvent {}

class SendOtpEvent extends RemoteSendOtpEvent {
  SendOtpEvent();
}

class OnChangePhone extends RemoteSendOtpEvent {
  String? phone;
  OnChangePhone(this.phone);
}

// class OtpFormValidationEvent extends RemoteSendOtpEvent{
//   String?
// }

