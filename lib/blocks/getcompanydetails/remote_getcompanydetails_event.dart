abstract class RemoteGetCompanyDetailsEvent {
  const RemoteGetCompanyDetailsEvent();
}

class getCompanyDetails extends RemoteGetCompanyDetailsEvent {
  String orgid;
  getCompanyDetails(this.orgid);
}
