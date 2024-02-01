import 'dart:async';

import '../../watermelon_mediator.dart';

/// This class represents an implementable class.
/// This overridden two handles for asynchronous and synchronous methods.
abstract class NotificationHandler<TRequest extends RequestModel<TResponse>,
    TResponse> {
  ///Synchronous request handler.
  TResponse handle(TRequest request);

  /// Asynchronous request handler.
  Future<TResponse> handleAsync(TRequest request);
}
