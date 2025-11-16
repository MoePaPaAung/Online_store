import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthButton extends AuthEvent {
  final String username;
  final String password;

  AuthButton(this.username, this.password);
}
