// ignore_for_file: implementation_imports
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';
import 'package:subscription_module/src/domain/entities/subscription.dart';

/// Data model for the shell state.
///
/// Contains the active company, current subscription, and user information
/// that is displayed in the shell layout (header, footer).
class ShellData extends Equatable {
  const ShellData({
    this.activeCompany,
    this.companies = const [],
    this.currentSubscription,
    this.user,
  });

  /// The currently active company in the workspace.
  final Company? activeCompany;

  /// List of all available companies for the user.
  final List<Company> companies;

  /// The current subscription of the user/organization.
  final Subscription? currentSubscription;

  /// The currently logged-in user.
  final User? user;

  /// Creates a copy of this [ShellData] with the given fields replaced.
  ShellData copyWith({
    Company? activeCompany,
    List<Company>? companies,
    Subscription? currentSubscription,
    User? user,
  }) {
    return ShellData(
      activeCompany: activeCompany ?? this.activeCompany,
      companies: companies ?? this.companies,
      currentSubscription: currentSubscription ?? this.currentSubscription,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [
    activeCompany,
    companies,
    currentSubscription,
    user,
  ];
}
