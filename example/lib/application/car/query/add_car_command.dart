import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../../domain/entities/car.dart';

@MediatSRequest(requestName: 'AddCarRequest')
class AddCarCommand implements RequestModel<void> {
  AddCarCommand({required this.car});

  final Car car;
}
