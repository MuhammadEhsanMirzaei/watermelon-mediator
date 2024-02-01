import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../../infrastructure/data_base/mock_up_data.dart';
import '../query/add_car_command.dart';

@MediatSHandler(requestName: 'AddCarRequest')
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
