import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/src/domain/constants/directory_error.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';

extension FailureExtension on Failure {
  String localizedMessage(AppLocalizations l10n) {
    return switch (code) {
      DirectoryError.anAccountWithThisCustomCodeAlreadyExists =>
        l10n.anAccountWithThisCustomCodeAlreadyExists,
      DirectoryError.blocError => l10n.blocError,
      DirectoryError.errorGettingCountries => l10n.errorGettingCountries,
      DirectoryError.errorGettingPersonDocumentTypes =>
        l10n.errorGettingPersonDocumentTypes,
      DirectoryError.invalidIdCardLength => l10n.invalidIdCardLength,
      DirectoryError.invalidCredentials => l10n.invalidCredentials,
      DirectoryError.theFileCouldNotBeRead => l10n.theFileCouldNotBeRead,
      DirectoryError.thereIsAlreadyUserWithThatIdCard =>
        l10n.thereIsAlreadyUserWithThatIdCard,
      DirectoryError.thereWasAnErrorSigningIn => l10n.thereWasAnErrorSigningIn,
      DirectoryError.userCouldNotBeRegistered => l10n.userCouldNotBeRegistered,
      _ => message.isNotEmpty ? message : l10n.anUnexpectedErrorOccurred,
    };
  }
}
