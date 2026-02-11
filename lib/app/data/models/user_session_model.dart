import 'package:hive/hive.dart';

part 'user_session_model.g.dart';

@HiveType(typeId: 1)
class UserSessionModel extends HiveObject {
  @HiveField(0)
  final String uid;

  @HiveField(1)
  final String email;

  @HiveField(2)
  final bool isLoggedIn;

  UserSessionModel({
    required this.uid,
    required this.email,
    required this.isLoggedIn,
  });
}