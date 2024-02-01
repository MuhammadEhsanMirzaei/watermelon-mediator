import 'line_model.dart';

/// The [HandlerLineModel] use for keep data related to each handler dart file.
class HandlerLineModel extends LineModel {
  HandlerLineModel(
      {required address,
      required String requestName,
      required String className})
      : super(address: address, requestName: requestName, className: className);
}
