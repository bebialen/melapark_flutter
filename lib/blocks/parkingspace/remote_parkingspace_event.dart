abstract class RemoteParkingspacesEvent{

  const RemoteParkingspacesEvent();
}

class GetParkingspaces extends RemoteParkingspacesEvent{
  final String lat;
  final String lng;
  const GetParkingspaces(this.lng,this.lat);
}