import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../../domain/use_case/car/add_car_command.dart';
import '../../data_base/mock_up_data.dart';

class AddCarCommandHandler implements RequestHandler<AddCarCommand, void> {
  final mockCars = MockUpData();

  @override
  void handle(AddCarCommand request) {
    mockCars.addCar(request.car.modelName);
  }

  @override
  Future<void> handleAsync(AddCarCommand request) {
    // You don't need to write here if you don't
    // need a asynchronous methods.
    throw UnimplementedError();
  }
}
