import 'line_model.dart';

/// The [RequestLineModel] use for keep data related to each request dart file.
class RequestLineModel extends LineModel {
  RequestLineModel(
      {required address,
      required String requestName,
      required String className})
      : super(address: address, requestName: requestName, className: className);
}
