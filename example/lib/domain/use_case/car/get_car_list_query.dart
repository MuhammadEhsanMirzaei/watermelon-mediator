import 'package:watermelon_mediator/watermelon_mediator.dart';

import 'get_car_list_response.dart';

@MediatSRequest(requestName: 'GetCarQuery')
class GetCarListQuery implements RequestModel<GetCarListResponse> {
  GetCarListQuery({required this.pageIndex, required this.orderNum});

  final int pageIndex;
  final int orderNum;
}
