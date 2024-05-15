abstract class RemoteDeleteVehicleDetailsEvent {}

class DeleteVehicleDetailsEvent extends RemoteDeleteVehicleDetailsEvent {
  DeleteVehicleDetailsEvent();
}

class OnDeleteVehicleDetails extends RemoteDeleteVehicleDetailsEvent {
  int? id;
  OnDeleteVehicleDetails(this.id);
}
//
// class OnChangeSegment extends RemoteSaveVehicleDetailsEvent {
//   String? segment;
//   OnChangeSegment(this.segment);
// }
//
// class OnChangeVehNo extends RemoteSaveVehicleDetailsEvent {
//   String? vehno;
//   OnChangeVehNo(this.vehno);
// }
//
// class OnChangeVehNo2 extends RemoteSaveVehicleDetailsEvent {
//   String? vehno2;
//   OnChangeVehNo2(this.vehno2);
// }
//
// class OnChangeVehNo3 extends RemoteSaveVehicleDetailsEvent {
//   String? vehno3;
//   OnChangeVehNo3(this.vehno3);
// }
//
// class OnChangeIsPrimary extends RemoteSaveVehicleDetailsEvent {
//   int? isPrimary;
//   OnChangeIsPrimary(this.isPrimary);
// }
//
// class OnChangeisOwner extends RemoteSaveVehicleDetailsEvent {
//   int? isOwner;
//   OnChangeisOwner(this.isOwner);
// }
