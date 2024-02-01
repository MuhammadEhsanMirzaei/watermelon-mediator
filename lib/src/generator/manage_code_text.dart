import 'line_model.dart';

class ManageCodeText {
  /// Create line by line RegisterRequest code
  String setCodeText(Map<String, List<LineModel>> map, String? saveTo) {
    final importString = _setImportsString(map, saveTo);
    final classString = _setClassString();
    var typesLine = '';
    map.forEach((key, value) {
      final registerType = _setRegisterTypesString(value[0], value[1]);
      typesLine = '$typesLine$registerType';
    });
    final endClass = _setEndClassString();
    final content = '$importString$classString$typesLine$endClass';
    return content;
  }

  /// Call [_setImportsString] to formmat each address of types.
  String _setImportsString(Map<String, List<LineModel>> map, String? saveTo) {
    final address = [];

    map.forEach((key, value) {
      for (var i = 0; i < value.length; i++) {
        address.add(value[i].address);
      }
    });
    final content = _setImportLine(address, saveTo);
    return content;
  }

  /// Formmat each address line.
  _setImportLine(List address, String? saveTo) {
    var content = '';
    const packageAddress =
        'import \'package:watermelon_mediator/watermelon_mediator.dart\';\n\n';
    content = packageAddress;
    for (String address in address) {
      final fixAddress = _setPrePath(address, saveTo);
      content = '${content}import \'$fixAddress\';\n';
    }
    content = '$content\n';
    return content;
  }

  /// It's part of [_setImportLine] formmating.
  /// It set to change prefix address to ../ for import use.
  String _setPrePath(String importString, String? saveTo) {
    final saveToSplitted = saveTo?.split('/') ?? [];
    var content = importString;

    final diffrenceCount = saveToSplitted.length;
    content = content.replaceAll('lib/', '');
    for (var i = 0; i < diffrenceCount - 1; i++) {
      const preDot = '../';
      content = '$preDot$content';
    }
    return content;
  }

  String _setClassString() {
    const content = 'class RequestsRegister {\n   RequestsRegister() {\n';
    return content;
  }

  String _setRegisterTypesString(LineModel request, LineModel handler) {
    var content =
        '     Mediator().register<${request.className}, ${handler.className}>(\n      () => ${handler.className}(), RegisterType.request);\n';
    return content;
  }

  String _setEndClassString() {
    var content = ' }\n}';
    return content;
  }
}
