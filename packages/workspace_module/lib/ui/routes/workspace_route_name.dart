import 'package:accrue_core/accrue_core.dart';

abstract class WorkspaceRouteName {
  const WorkspaceRouteName._();

  static const String gate = AccrueRouteName.workspaceGate;
  static const String empty = AccrueRouteName.workspaceEmpty;
  static const String select = AccrueRouteName.workspaceSelect;
  static const String createCompany = AccrueRouteName.workspaceCreateCompany;
}

abstract class WorkspaceRoutePath {
  const WorkspaceRoutePath._();

  static const String gate = AccrueRoutePath.workspaceGate;
  static const String empty = AccrueRoutePath.workspaceEmpty;
  static const String select = AccrueRoutePath.workspaceSelect;
  static const String createCompany = AccrueRoutePath.workspaceCreateCompany;
}
