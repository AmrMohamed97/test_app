import 'package:test_app/error/error.dart';

abstract class ChatState {}

class ChatStateInit extends ChatState {}

class ChatStateLoading extends ChatState {}
class ChatConnectSuccess extends ChatState {}
class ChatConnectError extends ChatState {
  final Failure failure;
  ChatConnectError(this.failure);
}

class SentMessageSuccess extends ChatState {}
class ReceiveMessageSuccess extends ChatState {}
