abstract class RemoteDeleteOrgDetailsEvent {
  const RemoteDeleteOrgDetailsEvent();
}

class DeleteOrgDetails extends RemoteDeleteOrgDetailsEvent {
  String? token;
  int? id;

   DeleteOrgDetails(this.token,this.id);
}
