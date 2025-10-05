import '../../../../core/network/network_interface.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_strings.dart';
import 'base_forma_datasource.dart';

@Injectable(as: BaseFormaDataSource)
class FormaDataSourceImpl implements BaseFormaDataSource {
  final BaseNetwork _network;
  FormaDataSourceImpl(this._network);
  @override
  Future getFormaProgramsList() async {
    return _network.get(ApiStrings.formaPrograms);
  }
}
