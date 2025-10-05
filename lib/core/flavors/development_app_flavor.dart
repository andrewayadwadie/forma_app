import 'base_app_flavor.dart';
import 'package:injectable/injectable.dart';

@singleton
class DevelopmentAppFlavor extends BaseAppFlavor {
  @override
  String get baseUrl => "http://159.223.136.134:3000/api/";

  @override
  String get title => "Forma Development";
}
