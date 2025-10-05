import '../../../../core/network/network_interface.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_strings.dart';
import '../../../../core/usecase/base_usecase.dart';
import 'base_program_details_datasource.dart';

@Injectable(as: BaseProgramDetailsDataSource)
class ProgramDetailsDataSourceImpl implements BaseProgramDetailsDataSource {
  final BaseNetwork _network;
  ProgramDetailsDataSourceImpl(this._network);

  @override
  Future showPackage(BaseShowItemParam params) async {
    return await _network.get("${ApiStrings.formaPrograms}/${params.id}");
  }
}
