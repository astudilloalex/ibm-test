import 'package:equatable/equatable.dart';

sealed class SignUpEvent extends Equatable {
  const SignUpEvent();
}

final class InitSignUpEvent extends SignUpEvent {
  const InitSignUpEvent();

  @override
  List<Object?> get props {
    return [];
  }
}

final class ChangeSelectedCountrySignUpEvent extends SignUpEvent {
  const ChangeSelectedCountrySignUpEvent({this.code});

  final String? code;

  @override
  List<Object?> get props {
    return [code];
  }
}

final class ChangeSelectedDocumentTypeSignUpEvent extends SignUpEvent {
  const ChangeSelectedDocumentTypeSignUpEvent({this.code});

  final String? code;

  @override
  List<Object?> get props {
    return [code];
  }
}

final class ChangePasswordVisibilitySignUpEvent extends SignUpEvent {
  const ChangePasswordVisibilitySignUpEvent();

  @override
  List<Object?> get props {
    return [];
  }
}

final class SubmitSignUpFormEvent extends SignUpEvent {
  const SubmitSignUpFormEvent();

  @override
  List<Object?> get props {
    return [];
  }
}

final class AcceptTermsSignUpEvent extends SignUpEvent {
  const AcceptTermsSignUpEvent({required this.accepted});

  final bool accepted;

  @override
  List<Object?> get props {
    return [accepted];
  }
}
