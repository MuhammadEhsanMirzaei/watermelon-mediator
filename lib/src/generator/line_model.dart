/// The [LineModel] use for keep data related to each dart file.
class LineModel {
  LineModel(
      {required this.address,
      required this.requestName,
      required this.className});

  final String address;
  final String requestName;
  final String className;
}
