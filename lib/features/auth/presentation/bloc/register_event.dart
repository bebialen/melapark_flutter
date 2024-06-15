abstract class RegistrationEvent {}

class UserRegisterEvent extends RegistrationEvent {
  final String phone;
  final String name;
  final String email;

  UserRegisterEvent(this.phone, this.name, this.email);
}
