import 'dart:convert';

import 'package:intl/intl.dart';

import 'post/log_code_model.dart';

class ExtendBookDetailsApiResponse {
  final bool status;
  final List<dynamic> response;

  ExtendBookDetailsApiResponse({
    required this.status,
    required this.response,
  });

  int get logCode {
    final List<dynamic> logCodesJson = response[0];
    return logCodesJson
        .map((json) => LogCode.fromJson(json))
        .toList()[0]
        .logCode;
  }

  factory ExtendBookDetailsApiResponse.fromJson(Map<String, dynamic> json) {
    return ExtendBookDetailsApiResponse(
      status: json['Status'],
      response: List<dynamic>.from(json['Response']),
    );
  }

  List<Vehicle> get vehicleDetails {
    final List<dynamic> detailsJson = response[1];
    return detailsJson.map((json) => Vehicle.fromJson(json)).toList();
  }

  Tariff? get getTariff {
    final List<dynamic> value = response[2];
    if (value.isNotEmpty) {
      return Tariff.fromJson(value[0]);
    }
    return null;
  }

  DataValue get getDataValue {
    final dynamic dataValueJson = response[5][0];
    return DataValue.fromJson(dataValueJson);
  }

  Contact get getContact {
    final dynamic contactJson = response[3][0];
    return Contact.fromJson(contactJson);
  }

  CurAvail get getCurAvail {
    final dynamic curAvailjson = response[6][0];
    return CurAvail.fromJson(curAvailjson);
  }

  DateRange get dateRange {
    final dynamic dateRangeJson = response[4][0];
    return DateRange.fromJson(dateRangeJson);
  }
}

class Tariff {
  final String parkingspaceid;
  final String tariffunit;
  final TariffDetail details;

  Tariff(
      {required this.parkingspaceid,
      required this.tariffunit,
      required this.details});
  factory Tariff.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic> jsonMap = jsonDecode(json['details']);

    TariffDetail tariffDetails = TariffDetail.fromJson(jsonMap);
    return Tariff(
        parkingspaceid: json['parkingspaceid'],
        tariffunit: json['tariffunit'],
        details: tariffDetails);
  }
}

class Vehicle {
  final int id;
  final String vehicleNo;
  final String vehicleType;
  final String segment;
  final int isPrimary;

  Vehicle({
    required this.id,
    required this.vehicleNo,
    required this.vehicleType,
    required this.segment,
    required this.isPrimary,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: json['id'],
      vehicleNo: json['vehicleno'],
      vehicleType: json['vehicletype'],
      segment: json['segment'],
      isPrimary: json['isprimary'],
    );
  }
}

class Contact {
  final String phone;
  final String email;

  Contact({
    required this.phone,
    required this.email,
  });

  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      phone: json['phone'],
      email: json['email'],
    );
  }
}

class DataValue {
  final String datavalue;

  DataValue({
    required this.datavalue,
  });

  factory DataValue.fromJson(Map<String, dynamic> json) {
    return DataValue(
      datavalue: json['datavalue'],
    );
  }
}

class CurAvail {
  final int curavail;

  CurAvail({
    required this.curavail,
  });

  factory CurAvail.fromJson(Map<String, dynamic> json) {
    return CurAvail(
      curavail: json['curavail'],
    );
  }
}

class TariffDetail {
  final String basedOn;
  final DateTime endDate;
  final List<Typedef> typeDefs;
  final String unitType;
  final DateTime startDate;
  final String schemeName;
  final String tariffName;

  TariffDetail({
    required this.basedOn,
    required this.endDate,
    required this.typeDefs,
    required this.unitType,
    required this.startDate,
    required this.schemeName,
    required this.tariffName,
  });

  Typedef typeDefByVehType(String type) {
    return this.typeDefs.firstWhere((element) => element.vehType == type);
  }

  factory TariffDetail.fromJson(Map<String, dynamic> json) {
    List<Typedef> typeDefs = (json['typedef'] as List)
        .map((typeDefJson) => Typedef.fromJson(typeDefJson))
        .toList();

    return TariffDetail(
      basedOn: json['basedon'],
      endDate: DateTime.parse(json['enddate']),
      typeDefs: typeDefs,
      unitType: json['unittype'],
      startDate: DateTime.parse(json['startdate']),
      schemeName: json['SchemeName'],
      tariffName: json['TariffName'],
    );
  }
}

class Typedef {
  final String pkType;
  final String vehType;
  final String custType;
  final UnitValues unitValues;

  Typedef({
    required this.pkType,
    required this.vehType,
    required this.custType,
    required this.unitValues,
  });

  Unit getPriceForDuration(String duration) {
    return unitValues.units
        .firstWhere((element) => element.unitEnd == duration);
  }

  List<Unit>? get fixedUnits {
    return unitValues.units
        .where((element) => element.chargingMethod.toLowerCase() == 'fixed')
        .toList();
  }

  Unit get unitForInitialDuration {
    return unitValues.units
        .firstWhere((element) => element.unitEnd == fixedUnits?[0].unitEnd);
  }

  factory Typedef.fromJson(Map<String, dynamic> json) {
    return Typedef(
      pkType: json['pktype'],
      vehType: json['vehtype'],
      custType: json['custtype'],
      unitValues: UnitValues.fromJson(json['unitvalues']),
    );
  }
}

class UnitValues {
  final List<Unit> units;
  final bool accumulateCharges;

  UnitValues({
    required this.units,
    required this.accumulateCharges,
  });

  get fixedUnits {
    units
        .where((element) => element.chargingMethod.toLowerCase() == 'fixed')
        .toList();
  }

  factory UnitValues.fromJson(Map<String, dynamic> json) {
    List<Unit> units = (json['units'] as List)
        .map((unitJson) => Unit.fromJson(unitJson))
        .toList();

    return UnitValues(
      units: units,
      accumulateCharges: json['accumulatecharges'] == 'True',
    );
  }
}

class Unit {
  final String price;
  final String unitEnd;
  final String unitStart;
  final String chargingMethod;

  Unit({
    required this.price,
    required this.unitEnd,
    required this.unitStart,
    required this.chargingMethod,
  });

  factory Unit.fromJson(Map<String, dynamic> json) {
    return Unit(
      price: json['price'],
      unitEnd: json['unitend'],
      unitStart: json['unitstart'],
      chargingMethod: json['chargingmethod'],
    );
  }
}

class DateRange {
  String startDate;
  String endDate;

  DateRange({
    required this.startDate,
    required this.endDate,
  });

  factory DateRange.fromJson(Map<String, dynamic> json) {
    return DateRange(
      startDate: json['startdate'],
      endDate: json['enddate'],
    );
  }
  DateTime getEndDateAsDateTime() {
    // Assuming endDate format is "10:29 PM 17-05-2024"
    return DateFormat("hh:mm a dd-MM-yyyy").parse(endDate);
  }
}
