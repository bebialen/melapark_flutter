abstract class RemoteSaveVehicleDetailsEvent {

}

class SaveVehicleDetailsEvent extends RemoteSaveVehicleDetailsEvent {
  String? token;
  String?vehtype;
  String?vehno;
  String?vehmake;
  String?vehmodel;
  SaveVehicleDetailsEvent(this.token, this.vehtype, this.vehno, this.vehmake, this.vehmodel);
}