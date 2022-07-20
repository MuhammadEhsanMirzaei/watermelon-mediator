import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../entities/car.dart';

class GetCarListQuery implements RequestModel<List<Car>> {
  GetCarListQuery({required this.pageIndex, required this.orderNum});

  final int pageIndex;
  final int orderNum;
}
