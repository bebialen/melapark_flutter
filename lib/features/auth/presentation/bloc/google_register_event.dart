abstract class GoogleRegisterEvent {}

class GoogleUserRegisterEvent extends GoogleRegisterEvent {
  final String profileId;
  final String name;
  final String email;
  final String image;

  GoogleUserRegisterEvent(this.profileId, this.name, this.email, this.image);
}
