import 'dart:async';

import 'instance_builder.dart';
import 'register_type.dart';
import 'request/request.dart';

typedef RequestCompleterCallBack<TResponse> = Function(TResponse);

class Mediator {
  /// Singleton constructor of the class.
  factory Mediator() {
    return _instance;
  }
  Mediator._();
  static final Mediator _instance = Mediator._();

  final _requestHandlerCast = RequestHandlerManager();

  /// This method manages notifications or request sets.
  void register<TRequest extends RequestModel,
          THandler extends RequestHandler<dynamic, dynamic>>(
      InstanceBuilderCallback<THandler> handler, RegisterType registerType) {
    switch (registerType) {
      case RegisterType.request:
        {
          _requestHandlerCast.setHandler<TRequest, THandler>(handler);
          break;
        }
      case RegisterType.notification:
        {
          break;
        }
    }
  }

  /// This method calls the synchronous [RequestHandler] for
  /// the [RequestModel].
  R push<T extends RequestModel, R>(T request) {
    final requestHandler = _requestHandlerCast.getHandler<T>();
    final response = requestHandler.handle(request);
    return response;
  }

  /// This method calls the Asynchronous [RequestHandler] for
  /// the [RequestModel].
  Future<TResponse> pushAsync<TRequest extends RequestModel, TResponse>(
      TRequest request) async {
    final requestHandler = _requestHandlerCast.getHandler<TRequest>();
    final response = await requestHandler.handleAsync(request);
    return response;
  }

  /// This method calls the completer method, and the functionality
  /// is the same as [pushAsync], but it is cancelable and doesn't
  /// need to call [requestCompleter] if is canceled.
  ///
  /// It returns [CancelRequest], which allows it to cancel the request.
  CancelRequest
      pushCompleter<TRequest extends RequestModel<TResponse>, TResponse>(
          TRequest request,
          RequestCompleterCallBack<TResponse> requestCompleter) {
    final requestHandler = _requestHandlerCast.getHandler<TRequest>();
    final streamController = StreamController<TResponse>();
    streamController.stream.listen((response) {
      requestCompleter(response);
      streamController.close();
    });
    Future(() async {
      final response = await requestHandler.handleAsync(request);
      if (!streamController.isClosed) {
        streamController.add(response);
      }
    });
    final cencelRequest = CancelRequest(streamController: streamController);
    return cencelRequest;
  }
}
