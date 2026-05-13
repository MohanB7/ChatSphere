import 'package:mongo_dart/mongo_dart.dart';

class MongoService {
  static late Db db;
  static late DbCollection messageCollection;

  static Future connect() async {
    db = await Db.create("mongodb://127.0.0.1:27017/chatapp");
    await db.open();

    messageCollection = db.collection("messages");

    print("MongoDB Connected");
  }
}