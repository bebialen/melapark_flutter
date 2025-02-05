import 'package:parkochi/blocks/savevehicledetails_bloc/remote_savevehicledetails_event.dart';

import '../core/resources/data_state.dart';
import '../core/usecases/usecase.dart';
import '../models/post/ChangeVehicleDetailsResponseModel.dart';
import '../models/post/savevehicledetails_response_model.dart';
import '../repository/changevehicledetails_repository.dart';
import '../repository/save_vehicleDetails_repository.dart';

class SaveVehicleDetailsUsecase {
  final SaveVehicleDetailsRepository _saveVehicleDetailsEntityRepository;

  SaveVehicleDetailsUsecase(this._saveVehicleDetailsEntityRepository);

  @override
  Future<DataState<SaveVehicleDetailsResponse>> saveVehicleDetails(
      String? vehtype,
      String? segment,
      String? vehno,
      int? isprimary,
      int? isowner,
// <<<<<<< HEAD
      int?edit,
      int?id
      ) {
    return _saveVehicleDetailsEntityRepository.saveVehicleDetails(
        vehtype, segment, vehno, isprimary, isowner, edit,id);
// =======
//     int? edit,
//     int? id,
//   ) {
//     return _saveVehicleDetailsEntityRepository.saveVehicleDetails(
//         vehtype, segment, vehno, isprimary, isowner, edit, id);
// >>>>>>> f589b80c709336e77a683eae88b5b8cc8a88c558
  }
}
