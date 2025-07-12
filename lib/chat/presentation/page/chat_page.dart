import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/chat/presentation/manager/chat_cubit.dart';
import 'package:test_app/chat/presentation/manager/chat_state.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatCubit(),
      child: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          var cubit = context.read<ChatCubit>();
          return Scaffold(
            appBar: AppBar(title: Text("SignalR Chat")),
            body: Column(
              children: [
                IconButton(
                  onPressed: () => cubit.connectHup(),
                  icon: state is ChatStateLoading
                      ? CircularProgressIndicator()
                      : Icon(Icons.connect_without_contact),
                ),
                Expanded(
                  child: Row(
                    children: [
                      // Chat List
                      // SizedBox(
                      //   width: 200,
                      //   child: ListView(
                      //     children: _chats.map((chat) {
                      //       return ListTile(
                      //         title: Text(chat['userName']),
                      //         onTap: () {
                      //           _currentReceiverId = chat['userId'] as int;
                      //           // loadChat(chat['id'].toString());
                      //         },
                      //       );
                      //     }).toList(),
                      //   ),
                      // ),
                      // Messages
                      Expanded(
                        child: Column(
                          children: [
                            Expanded(
                              child: ListView(
                                children: cubit.messages.map((msg) {
                                  return ListTile(
                                    title: Text(
                                      "${msg['sender']}: ${msg['message']}",
                                      style: TextStyle(
                                        color: msg['isSent']
                                            ? Colors.green
                                            : null,
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: cubit.messageController,
                                    decoration: InputDecoration(
                                      labelText: "Message",
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.send),
                                  onPressed: () => cubit.sendMessage(
                                    content: cubit.messageController.text,
                                    receiverId: 20,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
