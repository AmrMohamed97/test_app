import 'package:dartz/dartz.dart';
import 'package:signalr_netcore/signalr_client.dart';
import 'package:test_app/error/error.dart';

abstract class ChatRepo {
  Future<Either<Failure, HubConnection>> connectHup();
  Future<Either<Failure,void>> sendMessage({required String content,required int receiverId});
}
