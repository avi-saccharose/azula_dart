import 'package:azula/azula.dart';
import 'package:azula/interpreter.dart';

void error(int line, String message) {
  report(line, "", message);
}

void report(int line, String where, String message) {
  print("[line $line] Error$where : $message");
}

void runtimeError(RuntimeException exception) {
  var hadRuntimeError = true;
  print("${exception.toString()}\n[line ${exception.token.line}]");
}
