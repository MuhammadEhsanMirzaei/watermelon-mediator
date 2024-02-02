import 'dart:io';

class ManageFile {
  List<String> existAddress = [];
  List<String> existDartAddress = [];

  Future lookup() async {
    await _lookExistAddress('lib');
    existAddress.add('lib/');
    await _lookDartFiles();
  }

  writeOnFile(String content, saveTo) async {
    final file = File(saveTo != null
        ? '$saveTo/requests_register.dart'
        : 'lib/requests_register.dart');
    final isFileExist = file.existsSync();
    if (isFileExist) {
      await file.delete();
    }
    await file.create();
    return file.writeAsStringSync(content);
  }

  Future<void> _lookExistAddress(String mainAddress) async {
    final streamDir = Directory(mainAddress).list();
    final dir = await streamDir.toList();
    for (var element in dir) {
      if (!element.uri.path.contains('.')) {
        existAddress.add(element.uri.path);
        await _lookExistAddress(element.uri.path);
      }
    }
  }

  _lookDartFiles() async {
    for (var i = 0; i < existAddress.length; i++) {
      await _lookExistFiles(existAddress[i]);
    }
  }

  Future<void> _lookExistFiles(String mainAddress) async {
    final streamDir = Directory(mainAddress).list();
    final entities = await streamDir.toList();
    for (var enity in entities) {
      if (enity.uri.path.contains('.dart')) {
        existDartAddress.add(enity.uri.path);
      }
    }
  }

  List<String> getExistDartAddress() {
    return existDartAddress;
  }
}
