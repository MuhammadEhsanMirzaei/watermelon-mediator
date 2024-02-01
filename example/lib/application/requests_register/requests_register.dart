import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../domain/use_case/car/add_car_command.dart';
import '../../application/car/handler/add_car_command_handler.dart';
import '../../domain/use_case/car/get_car_list_query.dart';
import '../../application/car/handler/get_car_list_query_handler.dart';

class RequestsRegister {
  RequestsRegister() {
    Mediator().register<AddCarCommand, AddCarCommandHandler>(
        () => AddCarCommandHandler(), RegisterType.request);
    Mediator().register<GetCarListQuery, GetCarListQueryHandler>(
        () => GetCarListQueryHandler(), RegisterType.request);
  }
}
