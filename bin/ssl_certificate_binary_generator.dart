import 'dart:io';

import 'package:path/path.dart';

///  For implementing with original certification
///  https://github.com/sb-dor/ssl_pinning/tree/master/lib

/// Util for byte list representation of certificate.
///
/// Pass the certificate file name as the first argument.
/// The certificate should be in the certs folder.
///
/// Run from the project root:
/// dart run bin/ssl_certificate_binary_generator.dart cert.pem
///
/// This reads certs/cert.pem and writes res/cert.dart.
///
/// Exit codes:
/// 0 - success
/// 1 - error
void main(List<String> arguments) {
  exitCode = 0;

  if (arguments.isEmpty) {
    exitCode = 1;

    throw Exception('You should set certificate name.');
  }

  var fileName = arguments[0];

  var certFile = File("certs/$fileName");

  if (!certFile.existsSync()) {
    exitCode = 1;

    throw Exception('File certificate ${certFile.path} not found.');
  }

  String fileNameWithoutExt = basenameWithoutExtension(certFile.path);

  var cert = certFile.readAsBytesSync();
  var res = "List<int> $fileNameWithoutExt = <int>[${cert.join(', ')}];";
  var resFile = File("res/$fileNameWithoutExt.dart");

  if (!resFile.existsSync()) {
    resFile.createSync(recursive: true);
  }

  resFile.writeAsString(res);
}
