import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../entities/car.dart';

class AddCarCommand implements RequestModel<void> {
  AddCarCommand({required this.car});

  final Car car;
}
