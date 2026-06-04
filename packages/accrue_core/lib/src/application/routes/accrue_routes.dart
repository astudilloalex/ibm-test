abstract class AccrueRouteName {
  const AccrueRouteName._();

  // App
  static const String splash = 'app.splash';

  // Auth
  static const String signIn = 'auth.signIn';
  static const String signUp = 'auth.signUp';

  // Dashboard
  static const String dashboard = 'dashboard.home';

  // Accounting
  static const String chartOfAccounts = 'accounting.chartOfAccounts';
  static const String chartOfAccountsForm = 'accounting.chartOfAccounts.form';
  static const String chartOfAccountsSearch = 'accounting.chartOfAccounts.search';

  // Workspace
  static const String workspaceGate = 'workspace.gate';
  static const String workspaceEmpty = 'workspace.empty';
  static const String workspaceSelect = 'workspace.select';
  static const String workspaceCreateCompany = 'workspace.createCompany';

  // Subscription
  static const String subscriptionPlans = 'subscription.plans';
}

abstract class AccrueRoutePath {
  const AccrueRoutePath._();

  // App
  static const String splash = '/splash';

  // Auth
  static const String signIn = '/auth/sign-in';
  static const String signUp = '/auth/sign-up';

  // Dashboard (Relative to /:companyCode)
  static const String dashboard = 'dashboard';

  // Accounting (Relative to /:companyCode)
  static const String chartOfAccounts = 'accounting/chart-of-accounts';
  static const String chartOfAccountsForm = 'accounting/chart-of-accounts/form';
  static const String chartOfAccountsSearch = 'accounting/chart-of-accounts/search';

  // Workspace
  static const String workspaceGate = '/workspace/gate';
  static const String workspaceEmpty = '/workspace/empty';
  static const String workspaceSelect = '/workspace/select';
  static const String workspaceCreateCompany = '/workspace/create-company';

  // Subscription
  static const String subscriptionPlans = '/subscription/plans';
}
