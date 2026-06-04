import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_event.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_state.dart';

class CreateCompanyBloc extends Bloc<CreateCompanyEvent, CreateCompanyState> {
  CreateCompanyBloc({
    required CountryService countryService,
    required PersonDocumentTypeService personDocumentTypeService,
    required CompanyService companyService,
  }) : _countryService = countryService,
       _personDocumentTypeService = personDocumentTypeService,
       _companyService = companyService,
       super(const CreateCompanyState()) {
    AppLogging.I.info('CreateCompanyBloc created', name: 'Bloc');
    on<InitCreateCompanyEvent>(_onInit);
    on<CountryChangedEvent>(_onCountryChanged);
    on<DocumentTypeChangedEvent>(_onDocumentTypeChanged);
    on<DateChangedEvent>(_onDateChanged);
    on<JuridicalPersonChangedEvent>(_onJuridicalPersonChanged);
    on<SubmitCreateCompanyEvent>(_onSubmit);
    add(const InitCreateCompanyEvent());
  }

  final CountryService _countryService;
  final PersonDocumentTypeService _personDocumentTypeService;
  final CompanyService _companyService;

  /// TextEditingControllers accessible from any widget via the Bloc.
  final TextEditingController idCardController = TextEditingController();
  final TextEditingController tradenameController = TextEditingController();
  final TextEditingController socialReasonController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Future<void> close() {
    idCardController.dispose();
    tradenameController.dispose();
    socialReasonController.dispose();
    descriptionController.dispose();
    AppLogging.I.info('CreateCompanyBloc closed', name: 'Bloc');
    return super.close();
  }

  Future<void> _onInit(
    InitCreateCompanyEvent event,
    Emitter<CreateCompanyState> emit,
  ) async {
    if (isClosed) return;
    List<Country> countries = [];
    Failure? failure;
    emit(state.init().copyWith(isLoading: true));
    try {
      final Either<Failure, List<Country>> result = await _countryService
          .getAll();
      result.fold(
        (fail) {
          failure = fail;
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
        name: 'CreateCompanyBloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoading: false,
            countries: countries,
            failure: Optional.of(failure),
          ),
        );
      }
    }
  }

  Future<void> _onCountryChanged(
    CountryChangedEvent event,
    Emitter<CreateCompanyState> emit,
  ) async {
    if (isClosed) return;
    List<PersonDocumentType> documentTypes = [];
    Failure? failure;
    emit(
      state.copyWith(
        selectedCountry: Optional.of(event.country),
        selectedDocumentType: Optional.empty(),
        failure: Optional.of(failure),
        documentTypes: const <PersonDocumentType>[],
      ),
    );
    try {
      final Either<Failure, List<PersonDocumentType>> result =
          await _personDocumentTypeService.getByCountryCode(event.country.code);
      result.fold(
        (fail) {
          failure = fail;
        },
        (types) {
          documentTypes = types;
        },
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'CreateCompanyBloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            failure: Optional.of(failure),
            documentTypes: documentTypes,
          ),
        );
      }
    }
  }

  void _onDocumentTypeChanged(
    DocumentTypeChangedEvent event,
    Emitter<CreateCompanyState> emit,
  ) {
    emit(state.copyWith(selectedDocumentType: Optional.of(event.documentType)));
  }

  void _onDateChanged(
    DateChangedEvent event,
    Emitter<CreateCompanyState> emit,
  ) {
    emit(state.copyWith(selectedDate: Optional.of(event.date)));
  }

  void _onJuridicalPersonChanged(
    JuridicalPersonChangedEvent event,
    Emitter<CreateCompanyState> emit,
  ) {
    emit(state.copyWith(isJuridicalPerson: event.value));
  }

  Future<void> _onSubmit(
    SubmitCreateCompanyEvent event,
    Emitter<CreateCompanyState> emit,
  ) async {
    if (isClosed) return;
    if (!(formKey.currentState?.validate() ?? false)) return;
    Failure? failure;
    bool isSuccess = false;
    emit(state.copyWith(isSubmitting: true, failure: Optional.of(failure)));
    try {
      final Company company = Company(
        id: 0,
        code: '',
        tradename: tradenameController.text,
        description: descriptionController.text.isEmpty
            ? null
            : descriptionController.text,
        active: true,
        creationDate: DateTime.now(),
        updateDate: DateTime.now(),
        person: Person(
          id: 0,
          code: '',
          idCard: idCardController.text,
          socialReason: socialReasonController.text.isEmpty
              ? null
              : socialReasonController.text,
          birthdate: state.selectedDate,
          juridicalPerson: state.isJuridicalPerson,
          idCardVerified: false,
          documentType: state.selectedDocumentType,
        ),
      );
      final Either<Failure, Company> result = await _companyService.create(
        company,
      );
      result.fold(
        (fail) {
          failure = fail;
        },
        (_) {
          isSuccess = true;
        },
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'CreateCompanyBloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isSubmitting: false,
            failure: Optional.of(failure),
            isSuccess: isSuccess,
          ),
        );
      }
    }
  }
}
