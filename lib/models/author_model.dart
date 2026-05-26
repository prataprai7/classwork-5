import 'package:uuid/uuid.dart';

class AuthorModel {
  final String authorId;
  final String authorName;

  AuthorModel({String? auhtorId, required this.authorName, required String auhtorName}) : authorId = auhtorId ?? const Uuid().v4();
}