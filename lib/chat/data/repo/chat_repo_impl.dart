import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:signalr_netcore/signalr_client.dart';
import 'package:test_app/chat/data/repo/chat_repo.dart';
import 'package:test_app/error/error.dart';

class ChatRepoImpl extends ChatRepo {
  HubConnection? connection;
  @override
  Future<Either<Failure, HubConnection>> connectHup() async {
    // final List<Map<String, dynamic>> messages = [];
    try {
      connection = HubConnectionBuilder()
          .withUrl(
            "https://aman.runasp.net/chathub",
            options: HttpConnectionOptions(
              accessTokenFactory: () async =>
                  "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJVc2VyTmFtZSI6IisyMDEwOTIzOTQwNjkiLCJqdGkiOiI1YzY0ZjBlMS0xZTM0LTQ4ODQtOWM4MS0zMmYxOTQzN2NjODQiLCJVc2VySWQiOiIxMSIsIkN1c3RvbWVySWQiOiI2IiwiRHJpdmVySWQiOiIiLCJyb2xlcyI6IkN1c3RvbWVyIiwiZXhwIjoxNzUyNjM2MTQ3LCJpc3MiOiJTZWN1cmVBcGkiLCJhdWQiOiJTZWN1cmVBcGlVc2VyIn0.9ptNFaJ5lcKz-L9M9ydRoAyQLiRO6ln0w4QMDtFIVR0",
            ),
          )
          .build();

      // connection?.onclose(({error}) {
      //   throw Exception(error);
      // });
    
      await connection?.start();
      return right(connection!);
    } catch (error) {
      if (error is DioException) {
        return left(
          ServerFailure(
            message:
                error.response?.data['message'] ?? 'opps there was an error',
            code: error.response?.statusCode,
          ),
        );
      } else {
        return left(
          ServerFailure(message: error.toString(), code: error.hashCode),
        );
      }
    }
  }

  @override
  Future<Either<Failure, void>> sendMessage({required String content,required int receiverId}) async {
    try {
      await connection?.invoke(
        // SendMessage is the method name in the hub
        // دى ميثود  موجوده ف الباك هتتنفذ لما اضغط ارسال لازم اكتب اسم  الميثود مظبوط
        "SendMessage",
        args: [receiverId, content],
      );
      return right(null);
    } catch (error) {
      if (error is DioException) {
        return left(
          ServerFailure(
            message:
                error.response?.data['message'] ?? 'opps there was an error',
            code: error.response?.statusCode,
          ),
        );
      } else {
        return left(
          ServerFailure(message: error.toString(), code: error.hashCode),
        );
      }
    }
  }
}
