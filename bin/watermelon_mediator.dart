import 'dart:io';

import 'package:watermelon_mediator/src/generator/manage_code_text.dart';
import 'package:watermelon_mediator/src/generator/manage_file.dart';
import 'package:watermelon_mediator/src/generator/manage_line.dart';
import 'package:watermelon_mediator/src/generator/manage_type.dart';

Future<void> main(List<String> args) async {
  try {
    String? saveTo;
    var argsLowerCase = [];
    for (var arg in args) {
      argsLowerCase.add(arg.toLowerCase());
    }
    if (argsLowerCase.isNotEmpty && argsLowerCase.first == '-path') {
      saveTo = args.last;
    }
    final manageFile = ManageFile();
    await manageFile.lookup();
    final address = manageFile.getExistDartAddress();
    final manageLine = ManageLine(address);
    final requestsLine = manageLine.getRequestsLine();
    final handlersLine = manageLine.getHandlerLine();
    final manageType = ManageType();
    manageType.setTypeMap(requestsLine, handlersLine);
    final getTypeMap = manageType.getTypeMap();
    final manageCodeText = ManageCodeText();
    final fileContent = manageCodeText.setCodeText(getTypeMap, saveTo);
    manageFile.writeOnFile(fileContent, saveTo);
  } catch (e) {
    stdout.write('An error happens');
  }
}
