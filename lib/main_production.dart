import 'core/flavors/production_app_flavor.dart';
import 'main.dart' as app;

void main(List<String> args) {
  app.main(flavor: ProductionAppFlavor());
}
