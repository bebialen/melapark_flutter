abstract class RemoteDeleteOrgDetailsEvent {
}

class DeleteOrgDetailsEvent extends RemoteDeleteOrgDetailsEvent {
  DeleteOrgDetailsEvent(
      );
}
class OnChangeIds extends RemoteDeleteOrgDetailsEvent {
  int? id;
  OnChangeIds(this.id);
}
