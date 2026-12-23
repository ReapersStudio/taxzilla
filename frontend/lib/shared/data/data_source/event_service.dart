import 'package:events_emitter/emitters/event_emitter.dart';

class EventService extends EventEmitter {
  EventService();

  void addEvent(String event) => emit(event);

  void listenEvent(String event, Function() callBack) =>
      on(event, (_) => callBack());

  void addEventWithData(String event, dynamic data) => emit(event, data);

  void listenEventWithData(String event, Function(dynamic) callBack) =>
      on(event, callBack);
}
