import 'dart:io';

import 'annotation/annotation_title.dart';
import 'handler_line_model.dart';
import 'request_line_model.dart';

class ManageLine {
  ManageLine(List<String> address) {
    _setLineModel(address);
  }

  final _requestsLine = List<RequestLineModel>.empty(growable: true);
  final _handlersLine = List<HandlerLineModel>.empty(growable: true);

  void _setLineModel(List<String> address) {
    for (var address in address) {
      final lines = File(address).readAsLinesSync();

      for (var line in lines) {
        if (line.contains(AnnotationTitle.request)) {
          final requestName =
              _setRequestName(line, AnnotationTitle.request.length);
          final className = _findClassName(lines);

          final lineModel = RequestLineModel(
              address: address, requestName: requestName, className: className);
          _requestsLine.add(lineModel);
        }

        if (line.contains(AnnotationTitle.handler)) {
          final requestName =
              _setRequestName(line, AnnotationTitle.handler.length);
          final className = _findClassName(lines);

          final lineModel = HandlerLineModel(
              address: address, requestName: requestName, className: className);
          _handlersLine.add(lineModel);
        }
      }
    }
  }

  String _findClassName(List<String> lines) {
    for (var line in lines) {
      final isContainClass = line.contains(' class ');
      final isContainClassAtFirst =
          line.contains('class ') && line.split(' ').first == 'class';
      if (isContainClass || isContainClassAtFirst) {
        final lineSplitted = line.split(' ');
        final classIndex = lineSplitted.indexOf('class');
        final className = lineSplitted[classIndex + 1];

        return className;
      }
    }
    throw Exception();
  }

  String _setRequestName(String line, int subStringCount) {
    final lineRemovedSpace = line.replaceAll(' ', '');

    final twoTypeString =
        lineRemovedSpace.substring(subStringCount, line.length - 2);
    final twoTypeSplited = twoTypeString.split('\'');

    final text = twoTypeSplited[1];
    return text;
  }

  List<RequestLineModel> getRequestsLine() => _requestsLine;

  List<HandlerLineModel> getHandlerLine() => _handlersLine;
}
