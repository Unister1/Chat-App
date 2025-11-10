import 'package:chat_app/Model/ChatModel.dart';
import 'package:chat_app/Model/UserModel.dart';

class ChatRoomModel {
  String? id;
  UserModel? sender;
  UserModel? receiver;
  List<ChatModel>? messages;
  int? unReadMessNo;
  String? lastMessage;
  String? lastMessageTimestamp;
  String? timestamp;

  ChatRoomModel({
    this.id,
    this.sender,
    this.receiver,
    this.messages,
    this.unReadMessNo,
    this.lastMessage,
    this.lastMessageTimestamp,
    this.timestamp,
  });

  ChatRoomModel.fromJson(Map<String, dynamic> json) {
    if (json['id'] is String) {
      id = json['id'];
    }
    if (json['sender'] != null) {
      sender = UserModel.fromJson(json['sender']);
    }
    if (json['receiver'] != null) {
      receiver = UserModel.fromJson(json['receiver']);
    }
    if (json['message'] is List) {
      messages =
          (json['message'] as List)
              .map((item) => ChatModel.fromJson(item))
              .toList();
    }
    if (json['unReadMessNo'] is int) {
      unReadMessNo = json['unReadMessNo'];
    }
    if (json['lastMessage'] is String) {
      lastMessage = json['lastMessage'];
    }
    if (json['lastMessageTimeStamp'] is String) {
      lastMessageTimestamp = json['lastMessageTimeStamp'];
    }
    if (json['timestamp'] is String) {
      timestamp = json['timestamp'];
    }
  }

  // To JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = {};

    if (id != null) _data["id"] = id;
    if (sender != null) _data["sender"] = sender!.toJson();
    if (receiver != null) _data["receiver"] = receiver!.toJson();
    if (messages != null) _data["message"] = messages;
    if (unReadMessNo != null) _data["unReadMessNo"] = unReadMessNo;
    if (lastMessage != null) _data["lastMessage"] = lastMessage;
    if (lastMessageTimestamp != null)
      _data["lastMessageTimeStamp"] = lastMessageTimestamp;
    if (timestamp != null) _data["timestamp"] = timestamp;

    return _data;
  }
}
