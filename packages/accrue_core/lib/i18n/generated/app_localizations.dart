import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @accounting.
  ///
  /// In en, this message translates to:
  /// **'Accounting'**
  String get accounting;

  /// No description provided for @accountingConsulting.
  ///
  /// In en, this message translates to:
  /// **'Accounting consulting'**
  String get accountingConsulting;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @advancedInventoryManagement.
  ///
  /// In en, this message translates to:
  /// **'Advanced inventory management'**
  String get advancedInventoryManagement;

  /// No description provided for @advancedReports.
  ///
  /// In en, this message translates to:
  /// **'Advanced reports'**
  String get advancedReports;

  /// No description provided for @allFeatures.
  ///
  /// In en, this message translates to:
  /// **'All features'**
  String get allFeatures;

  /// No description provided for @alreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAccount;

  /// No description provided for @anAccountWithThisCustomCodeAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'An account with this custom code already exists'**
  String get anAccountWithThisCustomCodeAlreadyExists;

  /// No description provided for @anUnexpectedErrorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred'**
  String get anUnexpectedErrorOccurred;

  /// No description provided for @annually.
  ///
  /// In en, this message translates to:
  /// **'Annually'**
  String get annually;

  /// No description provided for @api.
  ///
  /// In en, this message translates to:
  /// **'API'**
  String get api;

  /// No description provided for @apiCallLimits.
  ///
  /// In en, this message translates to:
  /// **'API call limits'**
  String get apiCallLimits;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Accrue'**
  String get appName;

  /// No description provided for @atLeastOneCaptalLetter.
  ///
  /// In en, this message translates to:
  /// **'At least one capital letter'**
  String get atLeastOneCaptalLetter;

  /// No description provided for @atLeastOneLowercaseLetter.
  ///
  /// In en, this message translates to:
  /// **'At least one lowercase letter'**
  String get atLeastOneLowercaseLetter;

  /// No description provided for @atLeastOneNumber.
  ///
  /// In en, this message translates to:
  /// **'At least one number'**
  String get atLeastOneNumber;

  /// No description provided for @atLeastOneSymbolX.
  ///
  /// In en, this message translates to:
  /// **'At least one symbol: {symbols}'**
  String atLeastOneSymbolX(String symbols);

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @backToList.
  ///
  /// In en, this message translates to:
  /// **'Back to list'**
  String get backToList;

  /// No description provided for @bankReconciliation.
  ///
  /// In en, this message translates to:
  /// **'Bank reconciliation'**
  String get bankReconciliation;

  /// No description provided for @basicBilling.
  ///
  /// In en, this message translates to:
  /// **'Basic billing'**
  String get basicBilling;

  /// No description provided for @basicChartAccounts.
  ///
  /// In en, this message translates to:
  /// **'Basic chart of accounts'**
  String get basicChartAccounts;

  /// No description provided for @basicInventoryManagement.
  ///
  /// In en, this message translates to:
  /// **'Basic inventory management'**
  String get basicInventoryManagement;

  /// No description provided for @basicReports.
  ///
  /// In en, this message translates to:
  /// **'Basic reports'**
  String get basicReports;

  /// No description provided for @blocError.
  ///
  /// In en, this message translates to:
  /// **'Bloc error'**
  String get blocError;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @chartOfAccounts.
  ///
  /// In en, this message translates to:
  /// **'Chart of accounts'**
  String get chartOfAccounts;

  /// No description provided for @choosePlanBusinessNeeds.
  ///
  /// In en, this message translates to:
  /// **'Choose the plan that best suits your business needs'**
  String get choosePlanBusinessNeeds;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @companies.
  ///
  /// In en, this message translates to:
  /// **'Companies'**
  String get companies;

  /// No description provided for @companyRequiresSubscription.
  ///
  /// In en, this message translates to:
  /// **'To create a company, you need an active subscription plan'**
  String get companyRequiresSubscription;

  /// No description provided for @completeAudit.
  ///
  /// In en, this message translates to:
  /// **'Complete audit'**
  String get completeAudit;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @copyNumber.
  ///
  /// In en, this message translates to:
  /// **'Copy number'**
  String get copyNumber;

  /// No description provided for @costCenters.
  ///
  /// In en, this message translates to:
  /// **'Cost centers'**
  String get costCenters;

  /// No description provided for @couldNotOpenWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Could not open WhatsApp'**
  String get couldNotOpenWhatsApp;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @createAStrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Create a strong password'**
  String get createAStrongPassword;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @createAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an Account'**
  String get createAnAccount;

  /// No description provided for @createCompany.
  ///
  /// In en, this message translates to:
  /// **'Create company'**
  String get createCompany;

  /// No description provided for @createYourFirstCompanyToStartUsingAccrue.
  ///
  /// In en, this message translates to:
  /// **'Create your first company to start using Accrue'**
  String get createYourFirstCompanyToStartUsingAccrue;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get currentPlan;

  /// No description provided for @customIntegrations.
  ///
  /// In en, this message translates to:
  /// **'Custom integrations'**
  String get customIntegrations;

  /// No description provided for @customReports.
  ///
  /// In en, this message translates to:
  /// **'Custom reports'**
  String get customReports;

  /// No description provided for @dailyBackups.
  ///
  /// In en, this message translates to:
  /// **'Daily backups'**
  String get dailyBackups;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Write a brief description of the economic activity and the purpose of the company...'**
  String get descriptionHint;

  /// No description provided for @descriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (Optional)'**
  String get descriptionOptional;

  /// No description provided for @disableAccount.
  ///
  /// In en, this message translates to:
  /// **'Disable account'**
  String get disableAccount;

  /// No description provided for @disableAccountConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to disable this account?'**
  String get disableAccountConfirmation;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @doNotHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get doNotHaveAnAccount;

  /// No description provided for @documentType.
  ///
  /// In en, this message translates to:
  /// **'Document type'**
  String get documentType;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @enableAccount.
  ///
  /// In en, this message translates to:
  /// **'Enable account'**
  String get enableAccount;

  /// No description provided for @enableAccountConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to enable this account?'**
  String get enableAccountConfirmation;

  /// No description provided for @enter.
  ///
  /// In en, this message translates to:
  /// **'Enter'**
  String get enter;

  /// No description provided for @enterADisplayName.
  ///
  /// In en, this message translates to:
  /// **'Enter a display name'**
  String get enterADisplayName;

  /// No description provided for @enterCompanyDetailsDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the details to register a new entity in the system.'**
  String get enterCompanyDetailsDescription;

  /// No description provided for @enterYourEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get enterYourEmailAddress;

  /// No description provided for @enterYourFirstName.
  ///
  /// In en, this message translates to:
  /// **'Enter your first name'**
  String get enterYourFirstName;

  /// No description provided for @enterYourIDNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your ID number'**
  String get enterYourIDNumber;

  /// No description provided for @enterYourLastName.
  ///
  /// In en, this message translates to:
  /// **'Enter your last name'**
  String get enterYourLastName;

  /// No description provided for @errorGettingCountries.
  ///
  /// In en, this message translates to:
  /// **'Error getting countries'**
  String get errorGettingCountries;

  /// No description provided for @errorGettingPersonDocumentTypes.
  ///
  /// In en, this message translates to:
  /// **'Error getting person document types'**
  String get errorGettingPersonDocumentTypes;

  /// No description provided for @errorLoadingPlans.
  ///
  /// In en, this message translates to:
  /// **'Error loading plans'**
  String get errorLoadingPlans;

  /// No description provided for @executiveDashboard.
  ///
  /// In en, this message translates to:
  /// **'Executive dashboard'**
  String get executiveDashboard;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @fixedAssets.
  ///
  /// In en, this message translates to:
  /// **'Fixed assets'**
  String get fixedAssets;

  /// No description provided for @iAgreeToThe.
  ///
  /// In en, this message translates to:
  /// **'I agree to the'**
  String get iAgreeToThe;

  /// No description provided for @idCard.
  ///
  /// In en, this message translates to:
  /// **'ID card'**
  String get idCard;

  /// No description provided for @idLabel.
  ///
  /// In en, this message translates to:
  /// **'ID'**
  String get idLabel;

  /// No description provided for @identificationNumber.
  ///
  /// In en, this message translates to:
  /// **'Identification Number'**
  String get identificationNumber;

  /// No description provided for @identificationNumberHint.
  ///
  /// In en, this message translates to:
  /// **'E.g: 900.123.456-7'**
  String get identificationNumberHint;

  /// No description provided for @includeChildAccounts.
  ///
  /// In en, this message translates to:
  /// **'Include child accounts'**
  String get includeChildAccounts;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @incomeExpenseRecord.
  ///
  /// In en, this message translates to:
  /// **'Income/expense record'**
  String get incomeExpenseRecord;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password'**
  String get invalidCredentials;

  /// No description provided for @invalidIdCardLength.
  ///
  /// In en, this message translates to:
  /// **'Invalid ID card length'**
  String get invalidIdCardLength;

  /// No description provided for @juridicalPerson.
  ///
  /// In en, this message translates to:
  /// **'Person Type'**
  String get juridicalPerson;

  /// No description provided for @juridicalPersonDescription.
  ///
  /// In en, this message translates to:
  /// **'Enable if registering a legal entity (company). Disable for a natural person (individual).'**
  String get juridicalPersonDescription;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @manage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get manage;

  /// No description provided for @manageCompanyDescription.
  ///
  /// In en, this message translates to:
  /// **'Take control of sales, expenses, and much more.'**
  String get manageCompanyDescription;

  /// No description provided for @manageYourCompany.
  ///
  /// In en, this message translates to:
  /// **'Manage Your Company'**
  String get manageYourCompany;

  /// No description provided for @maxCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Currencies'**
  String get maxCurrencies;

  /// Tooltip for the hamburger menu icon
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @minimumXCharacters.
  ///
  /// In en, this message translates to:
  /// **'Minimum {count} characters'**
  String minimumXCharacters(int count);

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @multiCurrency.
  ///
  /// In en, this message translates to:
  /// **'Multi-currency'**
  String get multiCurrency;

  /// No description provided for @myCompanies.
  ///
  /// In en, this message translates to:
  /// **'My companies'**
  String get myCompanies;

  /// No description provided for @newCompany.
  ///
  /// In en, this message translates to:
  /// **'New Company'**
  String get newCompany;

  /// No description provided for @newCompanyButton.
  ///
  /// In en, this message translates to:
  /// **'New Company'**
  String get newCompanyButton;

  /// No description provided for @niifReports.
  ///
  /// In en, this message translates to:
  /// **'NIIF reports'**
  String get niifReports;

  /// No description provided for @noCompanyCreatedYet.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any company created yet'**
  String get noCompanyCreatedYet;

  /// No description provided for @noPlansAvailable.
  ///
  /// In en, this message translates to:
  /// **'No plans available'**
  String get noPlansAvailable;

  /// No description provided for @numberCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Number copied to clipboard'**
  String get numberCopiedToClipboard;

  /// No description provided for @openWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Open WhatsApp'**
  String get openWhatsApp;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordRequirements.
  ///
  /// In en, this message translates to:
  /// **'Password requirements'**
  String get passwordRequirements;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @pleaseEnterAValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get pleaseEnterAValidEmailAddress;

  /// No description provided for @pleaseEnterAValidIDNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid ID number'**
  String get pleaseEnterAValidIDNumber;

  /// No description provided for @pleaseEnterAValidSocialReason.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid social reason'**
  String get pleaseEnterAValidSocialReason;

  /// No description provided for @pleaseEnterAValidTradename.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid trade name'**
  String get pleaseEnterAValidTradename;

  /// No description provided for @pleaseEnterYourFirstName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your first name'**
  String get pleaseEnterYourFirstName;

  /// No description provided for @pleaseEnterYourLastName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your last name'**
  String get pleaseEnterYourLastName;

  /// No description provided for @pleaseSelectACountry.
  ///
  /// In en, this message translates to:
  /// **'Please select a country'**
  String get pleaseSelectACountry;

  /// No description provided for @pleaseSelectADocumentType.
  ///
  /// In en, this message translates to:
  /// **'Please select a document type'**
  String get pleaseSelectADocumentType;

  /// No description provided for @prioritySupport.
  ///
  /// In en, this message translates to:
  /// **'Priority support'**
  String get prioritySupport;

  /// No description provided for @projects.
  ///
  /// In en, this message translates to:
  /// **'Projects'**
  String get projects;

  /// No description provided for @reload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get reload;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get rememberMe;

  /// No description provided for @repeatPassword.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get repeatPassword;

  /// Label indicating the amount of money saved annually
  ///
  /// In en, this message translates to:
  /// **'Save {amount} per year'**
  String saveAmountPerYear(String amount);

  /// No description provided for @secureData.
  ///
  /// In en, this message translates to:
  /// **'Secure Data'**
  String get secureData;

  /// No description provided for @secureDataDescription.
  ///
  /// In en, this message translates to:
  /// **'Your information is protected and secure.'**
  String get secureDataDescription;

  /// No description provided for @selectLegalType.
  ///
  /// In en, this message translates to:
  /// **'Select legal type'**
  String get selectLegalType;

  /// No description provided for @selectOperationCountry.
  ///
  /// In en, this message translates to:
  /// **'Select operation country'**
  String get selectOperationCountry;

  /// No description provided for @selectPlan.
  ///
  /// In en, this message translates to:
  /// **'Select plan'**
  String get selectPlan;

  /// No description provided for @selectTheCountry.
  ///
  /// In en, this message translates to:
  /// **'Select the country'**
  String get selectTheCountry;

  /// No description provided for @selectTheDocumentType.
  ///
  /// In en, this message translates to:
  /// **'Select the document type'**
  String get selectTheDocumentType;

  /// No description provided for @serviceLevelAgreement.
  ///
  /// In en, this message translates to:
  /// **'SLA'**
  String get serviceLevelAgreement;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @socialReason.
  ///
  /// In en, this message translates to:
  /// **'Legal Name'**
  String get socialReason;

  /// No description provided for @socialReasonHint.
  ///
  /// In en, this message translates to:
  /// **'E.g: Accrue S.A.S.'**
  String get socialReasonHint;

  /// No description provided for @socialReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Social Reason'**
  String get socialReasonLabel;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @startDateOptional.
  ///
  /// In en, this message translates to:
  /// **'Start Date (Optional)'**
  String get startDateOptional;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @subscriptionPlans.
  ///
  /// In en, this message translates to:
  /// **'Subscription plans'**
  String get subscriptionPlans;

  /// No description provided for @supportAndAssistance.
  ///
  /// In en, this message translates to:
  /// **'Support and Assistance'**
  String get supportAndAssistance;

  /// No description provided for @supportDescription.
  ///
  /// In en, this message translates to:
  /// **'We are here to help you at all times.'**
  String get supportDescription;

  /// No description provided for @termmsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termmsAndConditions;

  /// No description provided for @thereIsAlreadyUserWithThatIdCard.
  ///
  /// In en, this message translates to:
  /// **'There is already user with that ID card'**
  String get thereIsAlreadyUserWithThatIdCard;

  /// No description provided for @thereWasAnErrorSigningIn.
  ///
  /// In en, this message translates to:
  /// **'There was an error signing in'**
  String get thereWasAnErrorSigningIn;

  /// No description provided for @toSubscribeToPlanContactUs.
  ///
  /// In en, this message translates to:
  /// **'To subscribe to the {planName} plan, please contact us via WhatsApp:'**
  String toSubscribeToPlanContactUs(String planName);

  /// No description provided for @tradename.
  ///
  /// In en, this message translates to:
  /// **'Trade Name'**
  String get tradename;

  /// No description provided for @tradenameHint.
  ///
  /// In en, this message translates to:
  /// **'E.g: Accrue Tech'**
  String get tradenameHint;

  /// No description provided for @transactionsPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Transactions/month'**
  String get transactionsPerMonth;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @understood.
  ///
  /// In en, this message translates to:
  /// **'Understood'**
  String get understood;

  /// No description provided for @unlimited.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get unlimited;

  /// No description provided for @userCouldNotBeRegistered.
  ///
  /// In en, this message translates to:
  /// **'User could not be registered'**
  String get userCouldNotBeRegistered;

  /// No description provided for @userRegisteredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'User registered successfully'**
  String get userRegisteredSuccessfully;

  /// No description provided for @users.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get users;

  /// No description provided for @viewSubscriptionPlans.
  ///
  /// In en, this message translates to:
  /// **'View Subscription Plans'**
  String get viewSubscriptionPlans;

  /// No description provided for @weakPasswordPleaseChooseAnotherOne.
  ///
  /// In en, this message translates to:
  /// **'Weak password, please choose another one'**
  String get weakPasswordPleaseChooseAnotherOne;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @whatsappDefaultMessage.
  ///
  /// In en, this message translates to:
  /// **'Hello! I am interested in subscribing to the {planName} plan. Could you provide me with more information?'**
  String whatsappDefaultMessage(String planName);

  /// No description provided for @whiteLabel.
  ///
  /// In en, this message translates to:
  /// **'White label'**
  String get whiteLabel;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @workspace.
  ///
  /// In en, this message translates to:
  /// **'Workspace'**
  String get workspace;

  /// No description provided for @selectCompany.
  ///
  /// In en, this message translates to:
  /// **'Select company'**
  String get selectCompany;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get subscription;

  /// No description provided for @plans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get plans;

  /// No description provided for @couldNotLoadChartOfAccounts.
  ///
  /// In en, this message translates to:
  /// **'Could not load chart of accounts'**
  String get couldNotLoadChartOfAccounts;

  /// No description provided for @noAccountsFound.
  ///
  /// In en, this message translates to:
  /// **'No accounts found'**
  String get noAccountsFound;

  /// No description provided for @noParentAccountsFound.
  ///
  /// In en, this message translates to:
  /// **'No parent accounts found'**
  String get noParentAccountsFound;

  /// No description provided for @noParentAccountsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No parent accounts are available right now.'**
  String get noParentAccountsAvailable;

  /// No description provided for @adjustSearchOrFiltersToViewOtherAccounts.
  ///
  /// In en, this message translates to:
  /// **'Adjust the search or change the filters to view other accounts.'**
  String get adjustSearchOrFiltersToViewOtherAccounts;

  /// No description provided for @featureAvailableSoon.
  ///
  /// In en, this message translates to:
  /// **'Feature available soon.'**
  String get featureAvailableSoon;

  /// No description provided for @manageOrganizationAccountingStructure.
  ///
  /// In en, this message translates to:
  /// **'Manage your organization\'s accounting structure'**
  String get manageOrganizationAccountingStructure;

  /// No description provided for @lazyLoadingEnabled.
  ///
  /// In en, this message translates to:
  /// **'Lazy loading enabled'**
  String get lazyLoadingEnabled;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @onDemand.
  ///
  /// In en, this message translates to:
  /// **'On demand'**
  String get onDemand;

  /// No description provided for @loaded.
  ///
  /// In en, this message translates to:
  /// **'Loaded'**
  String get loaded;

  /// No description provided for @expandParentAccountToLoadChildren.
  ///
  /// In en, this message translates to:
  /// **'Expand a parent account to load its child accounts.'**
  String get expandParentAccountToLoadChildren;

  /// No description provided for @clickToLoadChildAccounts.
  ///
  /// In en, this message translates to:
  /// **'Click to load child accounts'**
  String get clickToLoadChildAccounts;

  /// No description provided for @expandOrCollapseChildAccounts.
  ///
  /// In en, this message translates to:
  /// **'Expand or collapse child accounts'**
  String get expandOrCollapseChildAccounts;

  /// No description provided for @loadingChildAccounts.
  ///
  /// In en, this message translates to:
  /// **'Loading child accounts...'**
  String get loadingChildAccounts;

  /// No description provided for @couldNotLoadChildAccounts.
  ///
  /// In en, this message translates to:
  /// **'Could not load child accounts'**
  String get couldNotLoadChildAccounts;

  /// No description provided for @noChildAccountsFound.
  ///
  /// In en, this message translates to:
  /// **'No child accounts are available for this parent.'**
  String get noChildAccountsFound;

  /// No description provided for @accountViewAvailableSoon.
  ///
  /// In en, this message translates to:
  /// **'Account view {code} available soon.'**
  String accountViewAvailableSoon(String code);

  /// No description provided for @accountEditingAvailableSoon.
  ///
  /// In en, this message translates to:
  /// **'Account editing {code} available soon.'**
  String accountEditingAvailableSoon(String code);

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @searchByCodeOrName.
  ///
  /// In en, this message translates to:
  /// **'Search by code or name'**
  String get searchByCodeOrName;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @importExcel.
  ///
  /// In en, this message translates to:
  /// **'Import Excel'**
  String get importExcel;

  /// No description provided for @newAccount.
  ///
  /// In en, this message translates to:
  /// **'New Account'**
  String get newAccount;

  /// No description provided for @configureNewAccountDetails.
  ///
  /// In en, this message translates to:
  /// **'Configure the details of the new chart of account.'**
  String get configureNewAccountDetails;

  /// No description provided for @configureNewSubaccountDetails.
  ///
  /// In en, this message translates to:
  /// **'Configure the details of the new subaccount.'**
  String get configureNewSubaccountDetails;

  /// No description provided for @updateAccountDetails.
  ///
  /// In en, this message translates to:
  /// **'Update the details of this chart of account.'**
  String get updateAccountDetails;

  /// No description provided for @generalInformation.
  ///
  /// In en, this message translates to:
  /// **'General information'**
  String get generalInformation;

  /// No description provided for @customCode.
  ///
  /// In en, this message translates to:
  /// **'Custom code'**
  String get customCode;

  /// No description provided for @customCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Eg: 1.01'**
  String get customCodeHint;

  /// No description provided for @accountNameHint.
  ///
  /// In en, this message translates to:
  /// **'Eg: Current assets'**
  String get accountNameHint;

  /// No description provided for @accountType.
  ///
  /// In en, this message translates to:
  /// **'Account type'**
  String get accountType;

  /// No description provided for @selectAccountType.
  ///
  /// In en, this message translates to:
  /// **'Select an account type'**
  String get selectAccountType;

  /// No description provided for @parentAccount.
  ///
  /// In en, this message translates to:
  /// **'Parent account'**
  String get parentAccount;

  /// No description provided for @parentAccountHint.
  ///
  /// In en, this message translates to:
  /// **'Search by code or name (eg: 1)'**
  String get parentAccountHint;

  /// No description provided for @leaveBlankForFirstLevelAccount.
  ///
  /// In en, this message translates to:
  /// **'Leave blank if this is a first-level account.'**
  String get leaveBlankForFirstLevelAccount;

  /// No description provided for @otherOptions.
  ///
  /// In en, this message translates to:
  /// **'Other options'**
  String get otherOptions;

  /// No description provided for @importChartOfAccountsFromExcel.
  ///
  /// In en, this message translates to:
  /// **'Import chart of accounts from Excel'**
  String get importChartOfAccountsFromExcel;

  /// No description provided for @uploadAccountCatalogFromExcelDescription.
  ///
  /// In en, this message translates to:
  /// **'Upload your chart of accounts quickly from a spreadsheet file.'**
  String get uploadAccountCatalogFromExcelDescription;

  /// No description provided for @selectFile.
  ///
  /// In en, this message translates to:
  /// **'Select file'**
  String get selectFile;

  /// No description provided for @saveAccount.
  ///
  /// In en, this message translates to:
  /// **'Save account'**
  String get saveAccount;

  /// No description provided for @customCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a custom code'**
  String get customCodeRequired;

  /// No description provided for @accountNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter an account name'**
  String get accountNameRequired;

  /// No description provided for @accountTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select an account type'**
  String get accountTypeRequired;

  /// No description provided for @showingXOfYAccounts.
  ///
  /// In en, this message translates to:
  /// **'Showing {count} of {total} accounts'**
  String showingXOfYAccounts(int count, int total);

  /// No description provided for @code.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get code;

  /// No description provided for @accountName.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get accountName;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @level.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @load.
  ///
  /// In en, this message translates to:
  /// **'Load'**
  String get load;

  /// No description provided for @levelX.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String levelX(int level);

  /// No description provided for @viewAccount.
  ///
  /// In en, this message translates to:
  /// **'View account'**
  String get viewAccount;

  /// No description provided for @editAccount.
  ///
  /// In en, this message translates to:
  /// **'Edit account'**
  String get editAccount;

  /// No description provided for @assetLabel.
  ///
  /// In en, this message translates to:
  /// **'Asset'**
  String get assetLabel;

  /// No description provided for @addSubaccount.
  ///
  /// In en, this message translates to:
  /// **'Add subaccount'**
  String get addSubaccount;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @liabilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Liability'**
  String get liabilityLabel;

  /// No description provided for @equityLabel.
  ///
  /// In en, this message translates to:
  /// **'Equity'**
  String get equityLabel;

  /// No description provided for @incomeLabel.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get incomeLabel;

  /// No description provided for @expenseLabel.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expenseLabel;

  /// No description provided for @ociLabel.
  ///
  /// In en, this message translates to:
  /// **'OCI'**
  String get ociLabel;

  /// No description provided for @othersLabel.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get othersLabel;

  /// No description provided for @debitLabel.
  ///
  /// In en, this message translates to:
  /// **'Debit'**
  String get debitLabel;

  /// No description provided for @creditLabel.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get creditLabel;

  /// No description provided for @theFileCouldNotBeRead.
  ///
  /// In en, this message translates to:
  /// **'The file could not be read'**
  String get theFileCouldNotBeRead;

  /// No description provided for @importFinishedWithErrors.
  ///
  /// In en, this message translates to:
  /// **'Import Finished with Errors'**
  String get importFinishedWithErrors;

  /// No description provided for @successfullyImportedXFailedY.
  ///
  /// In en, this message translates to:
  /// **'Successfully imported {valid} accounts. Failed to import {invalid} accounts.'**
  String successfullyImportedXFailedY(int valid, int invalid);

  /// No description provided for @copyErrorsToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copy errors to clipboard'**
  String get copyErrorsToClipboard;

  /// No description provided for @importedXAccountsYErrorsFound.
  ///
  /// In en, this message translates to:
  /// **'Imported {valid} accounts. {invalid} errors found.'**
  String importedXAccountsYErrorsFound(int valid, int invalid);

  /// No description provided for @advancedSearch.
  ///
  /// In en, this message translates to:
  /// **'Advanced Search'**
  String get advancedSearch;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status: '**
  String get statusLabel;

  /// No description provided for @typesLabel.
  ///
  /// In en, this message translates to:
  /// **'Types: '**
  String get typesLabel;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level: '**
  String get levelLabel;

  /// No description provided for @enterFiltersAndPressSearch.
  ///
  /// In en, this message translates to:
  /// **'Enter filters and press Search to find accounts.'**
  String get enterFiltersAndPressSearch;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
