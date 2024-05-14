abstract class RemoteSaveOrgDetailsEvent {
  const RemoteSaveOrgDetailsEvent();
}

class saveOrgDetails extends RemoteSaveOrgDetailsEvent {
  String?token;
  String?orgid;
  String?email;
  String?empid;
  int?compid;
  int?edit;
  int?id;

  saveOrgDetails(this.token, this.orgid, this.email,this.empid,this.compid,this.edit,this.id);

}
