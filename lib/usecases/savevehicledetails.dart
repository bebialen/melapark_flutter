import 'package:winpark/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';

import '../core/resources/data_state.dart';
import '../core/usecases/usecase.dart';
import '../models/post/ChangeVehicleDetailsResponseModel.dart';
import '../models/post/savevehicledetails_response_model.dart';
import '../repository/changevehicledetails_repository.dart';
import '../repository/save_vehicleDetails_repository.dart';

class SaveVehicleDetailsUsecase{
  final SaveVehicleDetailsRepository _saveVehicleDetailsEntityRepository;

  SaveVehicleDetailsUsecase(this._saveVehicleDetailsEntityRepository);

  @override
  Future<DataState<SaveVehicleDetailsResponse>> saveVehicleDetails(
String? token, String?vehtype, String?vehmake, String?vehmodel, int?isprimary, int?isowner, String?segment) {
    return _saveVehicleDetailsEntityRepository.saveVehicleDetails(token, vehtype,vehmake,vehmodel,isprimary, isowner, segment );
  }
}