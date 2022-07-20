import 'package:flutter/material.dart';

import '../application/example_state_manager.dart';
import '../domain/entities/car.dart';

class CarListScreen extends StatefulWidget {
  const CarListScreen({Key? key}) : super(key: key);

  @override
  State<CarListScreen> createState() => _CarListScreenState();
}

class _CarListScreenState extends State<CarListScreen> {
  final stateManager = ExampleSateManager();
  final textFieldController = TextEditingController();
  List<Car> cars = [];
  var loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            cars.isEmpty
                ? const SizedBox(
                    height: 200.0,
                    width: 350.0,
                  )
                : SizedBox(
                    height: 200.0,
                    width: 350.0,
                    child: ListView.builder(
                      itemCount: cars.length,
                      itemBuilder: (context, index) {
                        return Text(cars[index].modelName);
                      },
                    ),
                  ),
            TextButton(
              onPressed: () async {
                setState(() {
                  loading = true;
                });
                final response = await stateManager.getTheListOfCars();
                setState(() {
                  cars = response;
                  loading = false;
                });
              },
              child: Text(loading ? "Getting ..." : "Get cars"),
            ),
            SizedBox(
              width: 250.0,
              child: TextField(
                controller: textFieldController,
                decoration: const InputDecoration(
                    hintText: "Add the new car name here"),
              ),
            ),
            TextButton(
              onPressed: () async {
                stateManager.addCar(textFieldController.text);
                textFieldController.text = "";
                _showDialog("New car added, get the list again");
              },
              child: const Text("Add"),
            ),
          ],
        ),
      ),
    );
  }

  void _showDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: Container(
          height: 75.0,
          width: 250.0,
          color: Colors.white,
          child: Text(message),
        ),
      ),
    );
  }
}
