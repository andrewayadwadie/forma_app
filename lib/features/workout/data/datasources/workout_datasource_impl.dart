import 'dart:developer';

import 'package:injectable/injectable.dart';

import 'package:forma/features/workout/domain/usecase/update_workout_progress_usecase.dart';

import '../../../../core/network/api_strings.dart';
import '../../../../core/network/network_interface.dart';
import '../../../../core/storage/secure_storage.dart';
import '../../../../core/storage/storage_keys.dart';
import 'base_workout_datasource.dart';

@Injectable(as: BaseWorkoutDataSource)
class WorkoutDataSourceImpl implements BaseWorkoutDataSource {
  final BaseNetwork _network;
  final SecureStorage _secureStorage;
  WorkoutDataSourceImpl(
    this._network,
    this._secureStorage,
  );
  @override
  Future updateWorkoutProgres(ProgressParams params) async {
    String? userId = await _secureStorage.getValue(StorageKeys.userId);
    log(" data : ${params.toJson()}");
    return await _network.put(
        "${ApiStrings.users}/$userId/${ApiStrings.subscriptions}/${params.subscriptionId}/${ApiStrings.updateWorkoutProgress}",
        data: params.toJson());
  }
}
