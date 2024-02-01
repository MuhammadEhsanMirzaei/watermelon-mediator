import '../exceptions/exceptions.dart';
import '../instance_builder.dart';
import '../../watermelon_mediator.dart';

/// This singleton class has to set and get a [RequestHandler]
/// type for every [RequestModel] type.
class RequestHandlerManager {
  /// Singleton constructor of the class.
  factory RequestHandlerManager() {
    return _instance;
  }
  RequestHandlerManager._();
  static final RequestHandlerManager _instance = RequestHandlerManager._();

  /// This map property keeps the [RequestModel] type as a key and
  /// one [InstanceBuilder] class as the value.
  /// We use it to save only one [RequestHandler] instance for each
  /// request type in the [InstanceBuilder].
  final _handlerMap = <String, InstanceBuilder>{};

  /// This method adds a [InstanceBuilder] class to the map storage
  /// for a [RequestModel] key if there is no value for that key.
  /// The [handler] callback property keeps a function to return an
  /// instance of the [RequestHandler] implementation.
  void setHandler<TRequest, THandler>(
      InstanceBuilderCallback<THandler> handler) {
    if (_handlerMap.containsKey(TRequest.toString())) {
      throw MediatorException(MediatorExceptionType.duplicateRequestHandler,
          'A handler registered for this type.');
    }

    final handlerInstanceBuilder = InstanceBuilder<THandler>(builder: handler);
    _handlerMap[TRequest.toString()] = handlerInstanceBuilder;
  }

  /// This method gets the [InstanceBuilder] for [RequestModel] from
  /// map storage and checks if there is an instance of  [RequestHandler]
  /// from before, then returns that. If not, creates a new instance by
  /// the builder and return that.
  RequestHandler getHandler<TRequest>() {
    if (!_handlerMap.containsKey(TRequest.toString())) {
      throw MediatorException(MediatorExceptionType.notRegistered,
          'There is no registered handler.');
    }
    final instanceBuilder =
        _handlerMap[TRequest.toString()]! as InstanceBuilder<RequestHandler>;
    instanceBuilder.dependency ??= instanceBuilder.builder();
    final requestHandler = instanceBuilder.dependency as RequestHandler;
    return requestHandler;
  }
}
