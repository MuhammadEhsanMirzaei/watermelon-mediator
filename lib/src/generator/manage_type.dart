import 'handler_line_model.dart';
import 'line_model.dart';
import 'request_line_model.dart';

class ManageType {
  final Map<String, List<LineModel>> _map = {};

  setTypeMap(List<RequestLineModel> requests, List<HandlerLineModel> handlers) {
    for (var i = 0; i < requests.length; i++) {
      final handler =
          handlers.firstWhere((h) => h.requestName == requests[i].requestName);
      _map[handler.requestName] = [];
      _map[handler.requestName]?.add(requests[i]);
      _map[handler.requestName]?.add(handler);
    }
  }

  Map<String, List<LineModel>> getTypeMap() => _map;
}
