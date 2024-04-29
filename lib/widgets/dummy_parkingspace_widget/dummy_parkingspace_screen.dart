import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:winpark/core/constants/constants.dart';
import 'package:winpark/widgets/dummy_parkingspace_widget/pilltag.dart';
import 'package:winpark/widgets/dummy_parkingspace_widget/ribbonbutton.dart';
import 'dart:convert';


import '../../core/constants/notificationconstants.dart';

class DummyParkingspaceScreen extends StatefulWidget {
  final ParkingsListResponse? parkingsList;
  final String token;
  final String orgId;
  final double? lat;
  final double? lng;

  DummyParkingspaceScreen({
    Key? key,
    this.parkingsList,
    required this.token,
    required this.orgId,
    this.lat,
    this.lng,
  }) : super(key: key);

  @override
  _DummyParkingspaceScreenState createState() => _DummyParkingspaceScreenState();
}

class _DummyParkingspaceScreenState extends State<DummyParkingspaceScreen> {
  int _selectedIndex = 0;
  CarouselController _carouselController = CarouselController();


  @override
  Widget build(BuildContext context) {
    int maxLength = 20;
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        height: 220,
        child: Column(
          children: [
            Container(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 180),
                  RibbonButton(
                    text: 'Booknow',
                    onTap: () {
                      navigateToBookingPage(_selectedIndex);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 50),
            Card(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 70, vertical: 20),
                child: Column(
                  children: [
                    Text('Value added services',overflow: TextOverflow.clip ,),
                    SizedBox(height: 20),
                    PillTag(text: 'null'),
                  ],
                ),
              ),
            ),
          ],

        ),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: FutureBuilder<List<ParkingsListModel>>(
              future: fetchParkingSpaces(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return CarouselSlider.builder(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index, realIndex) {
                      final parkingspace = snapshot.data![_selectedIndex];
                      return Column(
                        children: [
                          Image.network(
                            parkingspace.imageurl,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: 200,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(parkingspace.location),
                            ],
                          )
                        ],
                      );
                    },
                    carouselController: _carouselController,
                    options: CarouselOptions(
                      viewportFraction: 1,
                      onPageChanged: (index, reason) {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                      enableInfiniteScroll: true,
                      autoPlayInterval: Duration(seconds: 7),
                      autoPlayAnimationDuration: Duration(milliseconds: 2000),
                      pauseAutoPlayOnTouch: true,
                      enlargeCenterPage: false,
                      scrollPhysics: const PageScrollPhysics(),
                      pageSnapping: false,
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Text("${snapshot.error}");
                }
                return Center(child: CircularProgressIndicator());
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<List<ParkingsListModel>>(
              future: fetchParkingSpaces(),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return ListView.builder(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      final parkingspace = snapshot.data![index];
                      return Card(
                        margin: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                        elevation: 10,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          contentPadding: EdgeInsets.fromLTRB(0, 10, 30, 10),
                          leading: Container(
                            width: 12,
                            height: 400,
                            color: _selectedIndex == index
                                ? Colors.lightGreen
                                : Colors.transparent,
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              IconButton(onPressed: null, icon: Icon(Icons.location_on)),
                              Text(
                                parkingspace.parkingspacename.length <= maxLength
                                    ? parkingspace.parkingspacename
                                    : '${parkingspace.parkingspacename.substring(0, maxLength)}...',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),

                            ],
                          ),
                          subtitle: Container(
                            padding: EdgeInsets.fromLTRB(10, 0, 0, 0),
                            child: Row(

                                children: [
                              Icon(Icons.car_repair, color: Colors.lightGreen),
                              SizedBox(width: 5),
                              Icon(Icons.directions_bike_outlined, color: Colors.lightGreen),
                              SizedBox(width: 5),
                              Icon(Icons.motorcycle, color: Colors.lightGreen)
                            ]),
                          ),
                          trailing: Column(
                            children: [
                              Text(
                                parkingspace.availability != 0 ? 'Available' : 'Not Available',
                                style: TextStyle(color: Colors.lightGreen),
                              ),
                              SizedBox(height: 20),
                              Text(parkingspace.distanceinkm),
                            ],
                          ),
                          onTap: () {
                            setState(() {
                              _selectedIndex = index;
                              _carouselController.animateToPage(index);
                            });
                          },
                        ),
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  return Text("${snapshot.error}");
                }
                return Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ],
      ),
    );
  }

  void navigateToBookingPage(int index) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) =>Placeholder(selectedIndex: index),
    //   ),
    // );
  }

  Future<List<ParkingsListModel>> fetchParkingSpaces() async {
    final response = await http.get(Uri.parse(
        'https://pubapi.winpark.elvicto.in/api/usr_getparkingspacelist?token=${Token}&id=${orgId}&lat=${latQuery}&lng=76.9366'));

    if (response.statusCode == 200) {
      List<dynamic> jsonResponse = json.decode(response.body)['Response'][2];
      print(orgId);
      print(latQuery);
      return jsonResponse
          .map((data) => ParkingsListModel.fromJson(data))
          .toList();
    } else {
      throw Exception('Failed to load parking spaces');
    }
  }

//models
}

class ParkingsListModel {
  final String parkingspacename;
  final String imageurl;
  final String parkingspaceid;
  final String distanceinkm;
  final String vehicletype;
  final String location;
  final double longitude;
  final double latitude;
  final int availability;
  final int carcount;
  final int bikecount;

  ParkingsListModel({
    required this.parkingspacename,
    required this.imageurl,
    required this.parkingspaceid,
    required this.distanceinkm,
    required this.vehicletype,
    required this.location,
    required this.longitude,
    required this.latitude,
    required this.availability,
    required this.carcount,
    required this.bikecount,
  });
  factory ParkingsListModel.fromJson(Map<String, dynamic> json) {
    return ParkingsListModel(
      parkingspacename: json['parkingspacename'],
      // imageurl: json['imageurl'],
      imageurl: json['imageurl'],
      parkingspaceid: json['parkingspaceid'],
      distanceinkm: json['distanceinkm'],
      vehicletype: json['vehicletype'],
      location: json['location'],
      longitude: json['longitude'].toDouble(),
      latitude: json['latitude'].toDouble(),
      availability: json['availability'],
      carcount: json['carcount'],
      bikecount: json['bikecount'],
    );
  }
}



class ParkingsListResponse {
  final bool status;
  final List<dynamic> response;

  ParkingsListResponse({required this.status, required this.response});

  factory ParkingsListResponse.fromJson(Map<String, dynamic> json) {
    return ParkingsListResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<ParkingsList> get parkings {
    final List<dynamic> parkingsJson = response[3];
    return parkingsJson.map((json) => ParkingsList.fromJson(json)).toList();
  }

  List<ParkingLotStatistics> get parkingLotStatistics {
    final List<dynamic> parkingLotStatsJson = response[1];
    return parkingLotStatsJson.map((json) => ParkingLotStatistics.fromJson(json)).toList();
  }

  ServerStatus get serverStatus {
    final dynamic serverStatusJson = response[5];
    return ServerStatus.fromJson(serverStatusJson);
  }
}

class ParkingsList {
  final String parkingSpaceName;
  final List<String> imageUrl;
  final String parkingSpaceId;
  final String distanceInKm;
  final List<String> vehicleType;
  final String vas;
  final String location;
  final double longitude;
  final double latitude;
  final dynamic availability;
  final dynamic about;
  final int carCount;
  final int bikeCount;

  ParkingsList({
    required this.parkingSpaceName,
    required this.imageUrl,
    required this.parkingSpaceId,
    required this.distanceInKm,
    required this.vehicleType,
    required this.vas,
    required this.location,
    required this.longitude,
    required this.latitude,
    required this.availability,
    required this.about,
    required this.carCount,
    required this.bikeCount,
  });

  factory ParkingsList.fromJson(Map<String, dynamic> json) {
    return ParkingsList(
      parkingSpaceName: json['parkingspacename'],
      imageUrl: List<String>.from(json['imageurl']),
      parkingSpaceId: json['parkingspaceid'],
      distanceInKm: json['distanceinkm'],
      vehicleType: List<String>.from(json['vehicletype']),
      vas: json['vas'],
      location: json['location'],
      longitude: json['longitude'] != null ? json['longitude'].toDouble() : 0.0,
      latitude: json['latitude'] != null ? json['latitude'].toDouble() : 0.0,
      availability: json['availability'],
      about: json['about'],
      carCount: json['carcount'],
      bikeCount: json['bikecount'],
    );
  }
}

class ParkingLotStatistics {
  final String parkingLotName;
  final int carCount;
  final int bikeCount;

  ParkingLotStatistics({
    required this.parkingLotName,
    required this.carCount,
    required this.bikeCount,
  });

  factory ParkingLotStatistics.fromJson(Map<String, dynamic> json) {
    return ParkingLotStatistics(
      parkingLotName: json['parking_lot_name'],
      carCount: json['Car'],
      bikeCount: json['Bike'],
    );
  }
}

class ServerStatus {
  final int fieldCount;
  final int affectedRows;
  final int insertId;
  final int serverStatus;
  final int warningCount;
  final String message;
  final bool protocol41;
  final int changedRows;

  ServerStatus({
    required this.fieldCount,
    required this.affectedRows,
    required this.insertId,
    required this.serverStatus,
    required this.warningCount,
    required this.message,
    required this.protocol41,
    required this.changedRows,
  });

  factory ServerStatus.fromJson(Map<String, dynamic> json) {
    return ServerStatus(
      fieldCount: json['fieldCount'],
      affectedRows: json['affectedRows'],
      insertId: json['insertId'],
      serverStatus: json['serverStatus'],
      warningCount: json['warningCount'],
      message: json['message'],
      protocol41: json['protocol41'],
      changedRows: json['changedRows'],
    );
  }
}






