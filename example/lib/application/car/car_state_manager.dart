import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../domain/entities/car.dart';
import '../../domain/use_case/car/get_car_list_query.dart';
import '../../domain/use_case/car/get_car_list_response.dart';
import '../car/query/add_car_command.dart';

class CarSateManager {
  final _mediator = Mediator();

  Future<List<Car>> getTheListOfCars() async {
    final query = GetCarListQuery(pageIndex: 0, orderNum: 2);
    final carResponse =
        await _mediator.pushAsync<GetCarListQuery, GetCarListResponse>(query);
    return carResponse.cars;
  }

  void addCar(String name) {
    final car = Car(modelName: name);
    final command = AddCarCommand(car: car);
    _mediator.push(command);
  }
}
