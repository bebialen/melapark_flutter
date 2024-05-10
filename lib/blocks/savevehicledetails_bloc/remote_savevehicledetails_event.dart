abstract class RemoteSaveVehicleDetailsEvent {

}

class SaveVehicleDetailsEvent extends RemoteSaveVehicleDetailsEvent {
String? token;
String?vehtype;
String?segment;
String?vehno; 
int?isprimary;
int?isowner;
  SaveVehicleDetailsEvent(this.token, this.vehtype, this.segment, this.vehno, this.isprimary, this.isowner);
}