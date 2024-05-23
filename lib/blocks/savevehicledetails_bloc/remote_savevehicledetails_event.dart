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

// <<<<<<< HEAD
//   // // Validation logic for vehno
//   // bool isValid() {
//   //   return vehno != null && vehno!='';
//   // }
// =======
  // Validation logic for vehno
  bool isValid() {
    return vehno != null && vehno != '';
  }
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
}

class OnChangeVehNo2 extends RemoteSaveVehicleDetailsEvent {
  String? vehno2;
  OnChangeVehNo2(this.vehno2);
//
// <<<<<<< HEAD
//   // // Validation logic for vehno2
//   // bool isValid() {
//   //   return vehno2!='';
//   // }
// =======
  // Validation logic for vehno2
  bool isValid() {
    return vehno2 != '';
  }
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
}

class OnChangeVehNo3 extends RemoteSaveVehicleDetailsEvent {
  String? vehno3;
  OnChangeVehNo3(this.vehno3);

//   // Validation logic for vehno3
// <<<<<<< HEAD
//   // bool isValid() {
//   //   return  vehno3!='';
//   // }
// =======
  bool isValid() {
    return vehno3 != '';
  }
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
}

class OnChangeIsPrimary extends RemoteSaveVehicleDetailsEvent {
  int? isPrimary;
  OnChangeIsPrimary(this.isPrimary);
}

class OnChangeisOwner extends RemoteSaveVehicleDetailsEvent {
  int? isOwner;
  OnChangeisOwner(this.isOwner);
}

// <<<<<<< HEAD
class OnChangeisEdit extends RemoteSaveVehicleDetailsEvent {
  int? isEdit;
  OnChangeisEdit(this.isEdit);
}

// class OnChangeisId extends RemoteSaveVehicleDetailsEvent {
//   int? id;
//   OnChangeisId(this.id);
// }
// =======
class OnChangeSaveId extends RemoteSaveVehicleDetailsEvent {
  int? id;
  OnChangeSaveId(this.id);
}
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
