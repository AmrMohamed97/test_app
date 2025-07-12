import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:signalr_netcore/signalr_client.dart';
import 'package:test_app/chat/bloc_observer.dart';
import 'package:test_app/chat/presentation/page/chat_page.dart';

// import 'package:http/http.dart' as http;
// import 'dart:convert';
main() {
  Bloc.observer = MyBlocObserver();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatPage(),
    );
  }
}

// class ChatPage extends StatefulWidget {
//   const ChatPage({super.key});

//   @override
//   State<ChatPage> createState() => _ChatPageState();
// }

// class _ChatPageState extends State<ChatPage> {
//   HubConnection? _connection;
//   String? _currentToken;
//   // String? _currentChatId;
//   int? _currentReceiverId = 20; // رقم المستخدم اللى بكلمه
//   final List<Map<String, dynamic>> _messages = [];
//   final List<Map<String, dynamic>> _chats = [];
//   final _messageController = TextEditingController();
//   final _tokenController = TextEditingController();

//   @override
//   void dispose() {
//     _connection?.stop();
//     _messageController.dispose();
//     _tokenController.dispose();
//     super.dispose();
//   }

//   Future<void> connect() async {
//     _currentToken =
//         'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVc2VyTmFtZSI6IisyMDEwOTIzOTQwNjkiLCJqdGkiOiI0OTFhMTEyZS1hMTFjLTQwMTQtODJmMi1jYTgzYjgyNjA0NWMiLCJVc2VySWQiOiIxMSIsIkN1c3RvbWVySWQiOiI2IiwiRHJpdmVySWQiOiIiLCJyb2xlcyI6IkN1c3RvbWVyIiwiZXhwIjoxNzUyMDAwNTIzLCJpc3MiOiJTZWN1cmVBcGkiLCJhdWQiOiJTZWN1cmVBcGlVc2VyIn0.tyPioGr-Si33aEWvkB4kaa2e_CKA97hiAi_0pakN9vg'; //_tokenController.text.trim();
//     if (_currentToken == null || _currentToken!.isEmpty) return;

//     _connection = HubConnectionBuilder()
//         .withUrl(
//           // chathub is the hub(stream or websocket) name
//           "https://aman.runasp.net/chathub",
//           options: HttpConnectionOptions(
//             accessTokenFactory: () async => _currentToken!,
//           ),
//         )
//         // .configureLogging(LogLevel.information)
//         .build();
// // on is  used when sender send message
// // انا مستلم رساله هتجيلى عندى على اليسار
// _connection?.on("ReceiveMessage", (args) {
//   final data = args![0] as Map;
//   // if (data['chatId'] == _currentChatId) {
//   setState(() {
//     _messages.add({
//       "sender": "From ${data['senderId']}",
//       "message": data['message'],
//       "isSent": false,
//     });
//   });
//   // }
// });
// // انا باعت رساله هتجيلى عندى  على اليمين
// _connection?.on("MessageSent", (args) {
//   final data = args![0] as Map;
//   // if (data['chatId'] == _currentChatId) {
//   setState(() {
//     _messages.add({
//       "sender": "Sent to ${data['receiverId']}",
//       "message": data['message'],
//       "isSent": true,
//     });
//   });
//   // }
// });

//     await _connection?.start();
//     // fetchChats();
//   }

//   // Future<void> fetchChats() async {
//   //   final response = await http.get(
//   //     Uri.parse(
//   //       "https://aman.runasp.net/api/Chat/GetMyChats?pageIndex=1&pageSize=20",
//   //     ),
//   //     headers: {"Authorization": "Bearer $_currentToken"},
//   //   );
//   //   if (response.statusCode == 200) {
//   //     final data = json.decode(response.body);
//   //     setState(() {
//   //       _chats = List<Map<String, dynamic>>.from(data['data']);
//   //     });
//   //   }
//   // }

//   // Future<void> loadChat(String chatId) async {
//   //   _currentChatId = chatId;
//   //   setState(() {
//   //     _messages.clear();
//   //   });
//   //   final response = await http.get(
//   //     Uri.parse(
//   //       "https://aman.runasp.net/api/Chat/GetMessagesForChat?pageIndex=1&pageSize=50&chatId=$chatId",
//   //     ),
//   //     headers: {"Authorization": "Bearer $_currentToken"},
//   //   );
//   //   if (response.statusCode == 200) {
//   //     final data = json.decode(response.body);
//   //     setState(() {
//   //       _messages = List<Map<String, dynamic>>.from(
//   //         data['data'].map((msg) {
//   //           return {
//   //             "sender": msg['fromSender'] ? "You" : "User ${msg['senderId']}",
//   //             "message": msg['message'],
//   //             "isSent": msg['fromSender'],
//   //           };
//   //         }),
//   //       );
//   //     });
//   //   }
//   // }

// Future<void> sendMessage() async {
//   final content = _messageController.text.trim();
//   if (
//   // _currentChatId == null ||
//   content.isEmpty || _currentReceiverId == null) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Select a chat and write a message")),
//     );
//     return;
//   }
//   await _connection?.invoke(
//     // SendMessage is the method name in the hub
//     // دى ميثود  موجوده ف الباك هتتنفذ لما اضغط ارسال لازم اكتب اسم  الميثود مظبوط
//     "SendMessage",
//     args: [_currentReceiverId!, content],
//   );
//   _messageController.clear();
// }

//   @override
//   Widget build(BuildContext context) {
// return Scaffold(
//   appBar: AppBar(title: Text("SignalR Chat")),
//   body: Column(
//     children: [
//       Row(
//         children: [
//           Expanded(
//             child: TextField(
//               controller: _tokenController,
//               decoration: InputDecoration(labelText: "Token"),
//             ),
//           ),
//           ElevatedButton(
//             onPressed: () async {
//               _currentToken =
//                   'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVc2VyTmFtZSI6IisyMDEwOTIzOTQwNjkiLCJqdGkiOiI0OTFhMTEyZS1hMTFjLTQwMTQtODJmMi1jYTgzYjgyNjA0NWMiLCJVc2VySWQiOiIxMSIsIkN1c3RvbWVySWQiOiI2IiwiRHJpdmVySWQiOiIiLCJyb2xlcyI6IkN1c3RvbWVyIiwiZXhwIjoxNzUyMDAwNTIzLCJpc3MiOiJTZWN1cmVBcGkiLCJhdWQiOiJTZWN1cmVBcGlVc2VyIn0.tyPioGr-Si33aEWvkB4kaa2e_CKA97hiAi_0pakN9vg'; //_tokenController.text.trim();
//               if (_currentToken == null || _currentToken!.isEmpty) return;

//               _connection = HubConnectionBuilder()
//                   .withUrl(
//                     // chathub is the hub(stream or websocket) name
//                     "https://aman.runasp.net/chathub",
//                     options: HttpConnectionOptions(
//                       accessTokenFactory: () async => _currentToken!,
//                     ),
//                   )
//                   // .configureLogging(LogLevel.information)
//                   .build();
//               // on is  used when sender send message
//               // انا مستلم رساله هتجيلى عندى على اليسار
//               _connection?.on("ReceiveMessage", (args) {
//                 final data = args![0] as Map;
//                 // if (data['chatId'] == _currentChatId) {
//                 setState(() {
//                   _messages.add({
//                     "sender": "From ${data['senderId']}",
//                     "message": data['message'],
//                     "isSent": false,
//                   });
//                 });
//                 // }
//               });
//               // انا باعت رساله هتجيلى عندى  على اليمين
//               _connection?.on("MessageSent", (args) {
//                 final data = args![0] as Map;
//                 // if (data['chatId'] == _currentChatId) {
//                 setState(() {
//                   _messages.add({
//                     "sender": "Sent to ${data['receiverId']}",
//                     "message": data['message'],
//                     "isSent": true,
//                   });
//                 });
//                 // }
//               });

//               await _connection?.start();
//             },
//             child: Text("Connect"),
//           ),
//         ],
//       ),
//       Expanded(
//         child: Row(
//           children: [
//             // Chat List
//             SizedBox(
//               width: 200,
//               child: ListView(
//                 children: _chats.map((chat) {
//                   return ListTile(
//                     title: Text(chat['userName']),
//                     onTap: () {
//                       _currentReceiverId = chat['userId'] as int;
//                       // loadChat(chat['id'].toString());
//                     },
//                   );
//                 }).toList(),
//               ),
//             ),
//             // Messages
//             Expanded(
//               child: Column(
//                 children: [
//                   Expanded(
//                     child: ListView(
//                       children: _messages.map((msg) {
//                         return ListTile(
//                           title: Text(
//                             "${msg['sender']}: ${msg['message']}",
//                             style: TextStyle(
//                               color: msg['isSent'] ? Colors.green : null,
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: TextField(
//                           controller: _messageController,
//                           decoration: InputDecoration(labelText: "Message"),
//                         ),
//                       ),
//                       IconButton(
//                         icon: Icon(Icons.send),
//                         onPressed: sendMessage,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     ],
//   ),
// );
//   }
// }

//----------------------------------------------------

// import 'package:flutter/material.dart';
// import 'package:signalr_netcore/signalr_client.dart';

// void main() => runApp(SignalRTestApp());

// class SignalRTestApp extends StatelessWidget {
//   const SignalRTestApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: SignalRTestPage());
//   }
// }

// class SignalRTestPage extends StatefulWidget {
//   const SignalRTestPage({super.key});

//   @override
//   _SignalRTestPageState createState() => _SignalRTestPageState();
// }

// class _SignalRTestPageState extends State<SignalRTestPage> {
//   String _status = "Not connected";
//   HubConnection? _connection;

//   Future<void> connect() async {
//     setState(() => _status = "Connecting...");
//     try {
//       _connection = HubConnectionBuilder()
//           .withUrl(
//             "https://aman.runasp.net/chathub",
//             options: HttpConnectionOptions(
//               accessTokenFactory: () async =>
//                   "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVc2VyTmFtZSI6IisyMDEwOTIzOTQwNjkiLCJqdGkiOiI0OTFhMTEyZS1hMTFjLTQwMTQtODJmMi1jYTgzYjgyNjA0NWMiLCJVc2VySWQiOiIxMSIsIkN1c3RvbWVySWQiOiI2IiwiRHJpdmVySWQiOiIiLCJyb2xlcyI6IkN1c3RvbWVyIiwiZXhwIjoxNzUyMDAwNTIzLCJpc3MiOiJTZWN1cmVBcGkiLCJhdWQiOiJTZWN1cmVBcGlVc2VyIn0.tyPioGr-Si33aEWvkB4kaa2e_CKA97hiAi_0pakN9vg",
//             ),
//           )
//           .build();

//       _connection?.onclose(({error}) {
//         setState(() => _status = "Connection closed: $error");
//       });

//       await _connection?.start();
//       setState(() => _status = "Connected!");
//     } catch (e) {
//       setState(() => _status = "Connection failed: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("SignalR Test")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text(_status),
//             SizedBox(height: 20),
//             ElevatedButton(onPressed: connect, child: Text("Connect")),
//           ],
//         ),
//       ),
//     );
//   }
// }
