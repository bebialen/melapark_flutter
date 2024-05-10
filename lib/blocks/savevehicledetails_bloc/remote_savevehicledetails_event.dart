abstract class RemoteSaveVehicleDetailsEvent {

}

class SaveVehicleDetailsEvent extends RemoteSaveVehicleDetailsEvent {
String? token;
String?vehtype;
String?vehmake;
String?vehmodel; 
int?isprimary;
int?isowner;
String?segment;
  SaveVehicleDetailsEvent(this.token, this.vehtype, this.vehmake, this.vehmodel, this.isprimary, this.isowner, this.segment);
}