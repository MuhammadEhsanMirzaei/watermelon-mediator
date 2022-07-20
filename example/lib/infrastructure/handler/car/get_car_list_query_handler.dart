import 'package:example/infrastructure/data_base/mock_up_data.dart';
import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../../domain/entities/car.dart';
import '../../../domain/use_case/car/get_car_list_query.dart';

class GetCarListQueryHandler
    implements RequestHandler<GetCarListQuery, List<Car>> {
  final mockCars = MockUpData();

  @override
  List<Car> handle(GetCarListQuery request) {
    // You don't need to write here if you don't
    // need a synchronous methods.
    throw UnimplementedError();
  }

  @override
  Future<List<Car>> handleAsync(GetCarListQuery request) async {
    // This is the same as calling an API method.
    final response = await Future.delayed(
      const Duration(seconds: 3),
      () {
        List<Car> cars = [];
        mockCars.getCars().forEach(
              (element) => cars.add(
                Car(modelName: element),
              ),
            );
        return cars;
      },
    );
    return response;
  }
}
