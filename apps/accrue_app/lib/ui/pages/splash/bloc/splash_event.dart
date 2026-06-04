import 'package:equatable/equatable.dart';

sealed class SplashEvent extends Equatable {
  const SplashEvent();
}

final class CheckAuthStatusEvent extends SplashEvent {
  const CheckAuthStatusEvent();

  @override
  List<Object?> get props => [];
}
