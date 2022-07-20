import 'package:watermelon_mediator/watermelon_mediator.dart';

import '../../domain/use_case/car/add_car_command.dart';
import '../../domain/use_case/car/get_car_list_query.dart';
import '../../infrastructure/handler/car/add_car_command_handler.dart';
import '../../infrastructure/handler/car/get_car_list_query_handler.dart';

class RequestsRegister {
  RequestsRegister() {
    Mediator().register<GetCarListQuery, GetCarListQueryHandler>(
        () => GetCarListQueryHandler(), RegisterType.request);
    Mediator().register<AddCarCommand, AddCarCommandHandler>(
        () => AddCarCommandHandler(), RegisterType.request);
  }
}
