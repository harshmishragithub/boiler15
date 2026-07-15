import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String token;
  final String email;

  const User({required this.id, required this.token, required this.email});

  @override
  List<Object> get props => [id, token, email];
}
