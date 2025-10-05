import '../../../../core/network/network_interface.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_strings.dart';
import 'base_terms_datasource.dart';

@Injectable(as: BaseTermsDataSource)
class TermsDataSourceImpl implements BaseTermsDataSource {
  final BaseNetwork _network;
  TermsDataSourceImpl(this._network);

  @override
  Future getPolicyAndTerms() async {
    return await _network.get(ApiStrings.policyAndTerms);
  }
}
