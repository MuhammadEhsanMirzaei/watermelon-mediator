import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../../domain/entities/car.dart';
import '../../../domain/use_case/car/get_car_list_query.dart';
import '../../../domain/use_case/car/get_car_list_response.dart';
import '../../../infrastructure/data_base/mock_up_data.dart';

@MediatSHandler(requestName: 'GetCarQuery')
class GetCarListQueryHandler
    implements RequestHandler<GetCarListQuery, GetCarListResponse> {
  final mockCars = MockUpData();

  @override
  GetCarListResponse handle(GetCarListQuery request) {
    // You don't need to write here if you don't
    // need a synchronous methods.
    throw UnimplementedError();
  }

  @override
  Future<GetCarListResponse> handleAsync(GetCarListQuery request) async {
    // This method simulate a API call.
    final cars = await Future.delayed(
      const Duration(seconds: 3),
      () {
        List<Car> resultList = [];
        mockCars.getCars().forEach(
              (element) => resultList.add(
                Car(modelName: element),
              ),
            );
        return resultList;
      },
    );
    final response = GetCarListResponse(cars);
    return response;
  }
}
