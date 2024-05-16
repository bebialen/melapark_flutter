abstract class RemoteSaveOrgDetailsEvent {
  const RemoteSaveOrgDetailsEvent();
}

class saveOrgDetails extends RemoteSaveOrgDetailsEvent {
  saveOrgDetails();
}

class OnChangeOrgid extends RemoteSaveOrgDetailsEvent {
  String? orgid;
  OnChangeOrgid(this.orgid);
}

class OnChangeEmail extends RemoteSaveOrgDetailsEvent {
  String? email;
  OnChangeEmail(this.email);
}

class OnChangeEmpid extends RemoteSaveOrgDetailsEvent {
  String? empid;
  OnChangeEmpid(this.empid);
}

class OnChangeCompid extends RemoteSaveOrgDetailsEvent {
  int? compid;
  OnChangeCompid(this.compid);
}

class OnChangeEdit extends RemoteSaveOrgDetailsEvent {
  int? edit;
  OnChangeEdit(this.edit);
}

class OnChangeId extends RemoteSaveOrgDetailsEvent {
  int? id;
  OnChangeId(this.id);
}
