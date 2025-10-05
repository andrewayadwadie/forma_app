import 'base_app_flavor.dart';
import 'package:injectable/injectable.dart';

@singleton
class ProductionAppFlavor extends BaseAppFlavor {
  @override
  String get baseUrl => "https://jsonplaceholder.typicode.com/";

  @override
  String get title => "Forma";
}
