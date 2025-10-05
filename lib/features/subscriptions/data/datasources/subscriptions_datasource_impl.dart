import '../../../../core/network/network_interface.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_strings.dart';
import 'base_subscriptions_datasource.dart';

@Injectable(as: BaseSubscriptionsDataSource)
class SubscriptionsDataSourceImpl implements BaseSubscriptionsDataSource {
  final BaseNetwork _network;

  SubscriptionsDataSourceImpl(this._network);
  @override
  Future<void> subscripeToPackage() async {
    return await _network.post(ApiStrings.subscriptions);
  }

  @override
  Future getUserSubscriptionslist(String userId) async {
    return await _network.get(
      "${ApiStrings.users}/$userId/${ApiStrings.subscriptions}",
    );
  }
}
