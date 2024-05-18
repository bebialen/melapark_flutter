abstract class RemoteDeleteOrgDetailsEvent {
}

class DeleteOrgDetailsEvent extends RemoteDeleteOrgDetailsEvent {
  DeleteOrgDetailsEvent(
      );
}
class OnChangeId extends RemoteDeleteOrgDetailsEvent {
  int? id;
  OnChangeId(this.id);
}
