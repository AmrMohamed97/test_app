import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:signalr_netcore/signalr_client.dart';
import 'package:test_app/chat/data/repo/chat_repo.dart';
import 'package:test_app/chat/data/repo/chat_repo_impl.dart';
import 'package:test_app/chat/presentation/manager/chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatStateInit());
  ChatRepo chatRepo = ChatRepoImpl();
  TextEditingController messageController = TextEditingController();
  HubConnection? _connection;
  List<Map<String, dynamic>> messages = [];
  Future<void> connectHup() async {
    emit(ChatStateLoading());
    final result = await chatRepo.connectHup();
    result.fold(
      (l) {
        debugPrint("Error: ${l.message}");
        emit(ChatConnectError(l));
      },
      (connectedHup) {
        debugPrint("Success: connectedHup assigned");
        _connection = connectedHup;
//------------------------------------------------------------------------------
        // on is  used when sender send message
        // انا مستلم رساله هتجيلى عندى على اليسار
        _connection?.on("ReceiveMessage", (args) {
          debugPrint("ReceiveMessage event triggered");
          final data = args![0] as Map;
          // if (data['chatId'] == _currentChatId) {
          messages.add({
            "sender": "From ${data['senderId']}",
            "message": data['message'],
            "isSent": false,
            "sentAt": DateTime.now(),
          });
          emit(ReceiveMessageSuccess());
        });
        // });
        // انا باعت رساله هتجيلى عندى  على اليمين
        _connection?.on("MessageSent", (args) {
          debugPrint("  MessageSent triggered");
          final data = args![0] as Map;
          // if (data['chatId'] == _currentChatId) {
          messages.add({
            "sender": "Sent to ${data['receiverId']}",
            "message": data['message'],
            "isSent": true,
            "sentAt": DateTime.now(),
          });
          emit(SentMessageSuccess());
        });
//------------------------------------------------------------------------------
        emit(ChatConnectSuccess());
      },
    );
  }

  Future<void> sendMessage({
    required int receiverId,
    required String content,
  }) async {
    // final content = _messageController.text.trim();
    // if (
    // content.isEmpty || _currentReceiverId == null) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(content: Text("Select a chat and write a message")),
    //   );
    //   return;
    // }
    //------------------------------------------------------------------------------
    // await _connection?.invoke(
    //   // SendMessage is the method name in the hub
    //   // دى ميثود  موجوده ف الباك هتتنفذ لما اضغط ارسال لازم اكتب اسم  الميثود مظبوط
    //   "SendMessage",
    //   args: [20, content],
    // );
    await chatRepo.sendMessage(content: content, receiverId: receiverId);
    messageController.clear();
  }

  @override
  Future<void> close() {
    _connection?.stop();
    messageController.dispose();
    return super.close();
  }
}
