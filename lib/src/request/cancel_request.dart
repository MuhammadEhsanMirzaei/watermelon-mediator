import 'dart:async';

/// This class is used to cancel the async request if needed.
class CancelRequest {
  CancelRequest({required StreamController streamController})
      : _streamController = streamController;

  /// This controller was created in the [Mediator] class, and
  /// it is the streamer that duty to listen to the result of
  /// the handle method.
  final StreamController _streamController;

  ///Cancel listening to the request by disposing of the controller.
  void cancelRequest() {
    _streamController.close();
  }
}
