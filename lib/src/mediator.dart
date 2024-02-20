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

  /// The register method has to register a type [RequestModel] and the type handler [RequestHandler].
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
          _requestHandlerCast.setHandler<TRequest, THandler>(handler);
          break;
        }
    }
  }

  /// This method calls the synchronous [RequestHandler] for
  /// the [RequestModel].
  /// With only passing [RequestModel], to this method, the finding
  /// and calling the handler is on this method.
  R push<T extends RequestModel, R>(T request) {
    final requestHandler = _requestHandlerCast.getHandler<T>();
    final response = requestHandler.handle(request);
    return response;
  }

  /// This method calls the related Asynchronous [RequestHandler]
  /// handle method of the [RequestModel].
  /// With only passing [RequestModel], to this method, the finding
  /// and calling the handler is on this method.
  Future<TResponse> pushAsync<TRequest extends RequestModel, TResponse>(
      TRequest request) async {
    final requestHandler = _requestHandlerCast.getHandler<TRequest>();
    final response = await requestHandler.handleAsync(request);
    return response;
  }

  /// This method calls the completer method, and the functionality
  /// is the same as [pushAsync], but it is cancelable, for more info
  /// read about Cancel Activity pattern.
  ///
  /// It returns [CancelRequest], which allows it to cancel the request.
  /// So, if you want to stop listening for any reason, you call the
  /// cancel method.
  ///
  /// Assume you should ignore an API result depending on a condition
  /// status, with calling cancel, the API response never returns to
  /// your logic part.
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
