import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../domain/entities/car.dart';
import '../../domain/use_case/car/get_car_list_query.dart';
import '../../domain/use_case/car/add_car_command.dart';

class ExampleSateManager {
  final _mediator = Mediator();

  Future<List<Car>> getTheListOfCars() async {
    final query = GetCarListQuery(pageIndex: 0, orderNum: 2);
    final carList = await _mediator.pushAsync(query);
    return carList.cars;
  }

  void addCar(String name) {
    final car = Car(modelName: name);
    final command = AddCarCommand(car: car);
    _mediator.push(command);
  }
}
