import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:auth_module/src/application/user_service.dart';
import 'package:auth_module/src/domain/models/sign_up_data.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_event.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc({
    required CountryService countryService,
    required PersonDocumentTypeService personDocumenttypeService,
    required UserService userService,
  }) : _countryService = countryService,
       _personDocumentTypeService = personDocumenttypeService,
       _userService = userService,
       super(const SignUpState()) {
    AppLogging.I.info('SignUpBloc created', name: 'Bloc');
    on<InitSignUpEvent>(_onInitSignUpEvent);
    on<ChangeSelectedCountrySignUpEvent>(_onChangeSelectedCountrySignUpEvent);
    on<ChangeSelectedDocumentTypeSignUpEvent>(
      _onChangeSelectedDocumentTypeSignUpEvent,
    );
    on<ChangePasswordVisibilitySignUpEvent>(
      _onChangePasswordVisibilitySignUpEvent,
    );
    on<SubmitSignUpFormEvent>(_onSubmitSignUpFormEvent);
    on<AcceptTermsSignUpEvent>(_onAcceptTermsSignUpEvent);
    add(const InitSignUpEvent());
  }

  final CountryService _countryService;
  final PersonDocumentTypeService _personDocumentTypeService;
  final UserService _userService;
  final TextEditingController idCardController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController displayNameController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Future<void> close() {
    idCardController.dispose();
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    displayNameController.dispose();
    AppLogging.I.info('SignUpBloc closed', name: 'Bloc');
    return super.close();
  }

  Future<void> _onInitSignUpEvent(
    InitSignUpEvent event,
    Emitter<SignUpState> emit,
  ) async {
    if (isClosed) return;
    List<Country> countries = [];
    Failure? failure;
    try {
      emit(
        state.copyWith(
          countries: countries,
          failure: Optional.of(failure),
          isLoading: true,
          selectedCountryCode: Optional.empty(),
        ),
      );
      final Either<Failure, List<Country>> countryResponse =
          await _countryService.getAll();
      countryResponse.fold(
        (fail) {
          failure = fail.copyWith(canReload: true);
        },
        (data) {
          countries = data;
        },
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'Bloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            countries: countries,
            isLoading: false,
            failure: Optional.of(failure),
          ),
        );
        add(
          ChangeSelectedCountrySignUpEvent(code: countries.firstOrNull?.code),
        );
      }
    }
  }

  Future<void> _onChangeSelectedCountrySignUpEvent(
    ChangeSelectedCountrySignUpEvent event,
    Emitter<SignUpState> emit,
  ) async {
    if (isClosed || state.selectedCountryCode == event.code) return;
    List<PersonDocumentType> documentTypes = [];
    Failure? failure;
    try {
      emit(
        state.copyWith(
          isLoading: true,
          selectedCountryCode: Optional.of(event.code),
          selectedDocumentTypeCode: Optional.empty(),
          documentTypes: documentTypes,
          failure: Optional.of(failure),
        ),
      );
      final Either<Failure, List<PersonDocumentType>> response =
          await _personDocumentTypeService.getByCountryCode(event.code ?? '');
      response.fold(
        (fail) {
          failure = fail.copyWith(canReload: true);
        },
        (data) {
          documentTypes = data;
        },
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'Bloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoading: false,
            documentTypes: documentTypes,
            failure: Optional.of(failure),
          ),
        );
      }
    }
  }

  void _onChangeSelectedDocumentTypeSignUpEvent(
    ChangeSelectedDocumentTypeSignUpEvent event,
    Emitter<SignUpState> emit,
  ) {
    if (isClosed || state.selectedDocumentTypeCode == event.code) return;
    emit(state.copyWith(selectedDocumentTypeCode: Optional.of(event.code)));
  }

  void _onChangePasswordVisibilitySignUpEvent(
    ChangePasswordVisibilitySignUpEvent event,
    Emitter<SignUpState> emit,
  ) {
    if (isClosed) return;
    emit(state.copyWith(visiblePassword: !state.visiblePassword));
  }

  Future<void> _onSubmitSignUpFormEvent(
    SubmitSignUpFormEvent event,
    Emitter<SignUpState> emit,
  ) async {
    if (isClosed) return;
    if (!(formKey.currentState?.validate() ?? false)) return;
    Failure? failure;
    User? user;
    final SignUpData data = SignUpData(
      documentTypeId: state.documentTypes
          .firstWhere(
            (element) => element.code == state.selectedDocumentTypeCode,
          )
          .id,
      email: emailController.text,
      firstName: firstNameController.text,
      idCard: idCardController.text,
      lastName: lastNameController.text,
      password: passwordController.text,
      displayName: displayNameController.text,
    );
    try {
      emit(
        state.copyWith(
          isLoading: true,
          failure: Optional.of(failure),
          user: Optional.of(user),
        ),
      );
      final Either<Failure, User> response = await _userService.signUp(
        signUpData: data,
      );
      response.fold(
        (fail) {
          failure = fail;
        },
        (data) {
          user = data;
        },
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'Bloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoading: false,
            failure: Optional.of(failure),
            user: Optional.of(user),
          ),
        );
      }
    }
  }

  void _onAcceptTermsSignUpEvent(
    AcceptTermsSignUpEvent event,
    Emitter<SignUpState> emit,
  ) {
    if (isClosed) return;
    emit(state.copyWith(termsAccepted: event.accepted));
  }
}
