abstract class RemoteGetParkingsListMapEvent {
  const RemoteGetParkingsListMapEvent();
}

class GetParkingsListMap extends RemoteGetParkingsListMapEvent {
  final String lat;
  final String lng;
  final String orgId;

  const GetParkingsListMap(this.lat, this.lng, this.orgId);
}
