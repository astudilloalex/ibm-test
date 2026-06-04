export 'package:dio/dio.dart';

export 'accrue_network_injection.dart';
export 'src/http_client.dart';
export 'src/mixins/api_handler_mixin.dart';

const String kScheme = 'http';
const String kAuthority = 'localhost';
const int kPort = 18002;

const String kUrl = '$kScheme://$kAuthority:$kPort';
