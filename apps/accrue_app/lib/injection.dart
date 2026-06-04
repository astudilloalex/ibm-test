import 'package:accounting_module/accounting_module.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:accrue_storage/accrue_storage.dart';
import 'package:auth_module/auth_module.dart';
import 'package:subscription_module/subscription_module.dart';

final class Injection {
  const Injection._();

  static Future<void> register() async {
    await StorageInjection.register();
    await AccrueNetworkInjection.register();
    await AccrueDirectoryInjection.register();
    await AuthModuleInjection.register();
    await AccountingModuleInjection.register();
    await SubscriptionModuleInjection.register();
  }
}
