abstract class RemoteSaveVehicleDetailsEvent {}

class SaveVehicleDetailsEvent extends RemoteSaveVehicleDetailsEvent {
  SaveVehicleDetailsEvent();
}

class OnChangeVehType extends RemoteSaveVehicleDetailsEvent {
  String? vehtype;
  OnChangeVehType(this.vehtype);
}

class OnChangeSegment extends RemoteSaveVehicleDetailsEvent {
  String? segment;
  OnChangeSegment(this.segment);
}

class OnChangeVehNo extends RemoteSaveVehicleDetailsEvent {
  String? vehno;
  OnChangeVehNo(this.vehno);

  // // Validation logic for vehno
  // bool isValid() {
  //   return vehno != null && vehno!='';
  // }
}

class OnChangeVehNo2 extends RemoteSaveVehicleDetailsEvent {
  String? vehno2;
  OnChangeVehNo2(this.vehno2);

  // // Validation logic for vehno2
  // bool isValid() {
  //   return vehno2!='';
  // }
}

class OnChangeVehNo3 extends RemoteSaveVehicleDetailsEvent {
  String? vehno3;
  OnChangeVehNo3(this.vehno3);

  // Validation logic for vehno3
  // bool isValid() {
  //   return  vehno3!='';
  // }
}

class OnChangeIsPrimary extends RemoteSaveVehicleDetailsEvent {
  int? isPrimary;
  OnChangeIsPrimary(this.isPrimary);
}

class OnChangeisOwner extends RemoteSaveVehicleDetailsEvent {
  int? isOwner;
  OnChangeisOwner(this.isOwner);
}

class OnChangeisEdit extends RemoteSaveVehicleDetailsEvent {
  int? isEdit;
  OnChangeisEdit(this.isEdit);
}

class OnChangeisId extends RemoteSaveVehicleDetailsEvent {
  int? id;
  OnChangeisId(this.id);
}