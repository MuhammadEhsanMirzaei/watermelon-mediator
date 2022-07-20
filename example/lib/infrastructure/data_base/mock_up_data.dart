class MockUpData {
  factory MockUpData() {
    return _instance;
  }
  MockUpData._();
  static final MockUpData _instance = MockUpData._();

  final _carDataBase = [
    "Bolero Pik-Up",
    "Maruti Suzuki",
    "Mahindra",
    "Hyundai Creta"
  ];

  List<String> getCars() {
    return _carDataBase;
  }

  void addCar(String value) {
    _carDataBase.add(value);
  }
}
