import 'dart:io';

import 'package:azula/azula.dart' as azula;
import 'package:azula/scanner.dart';

void runFile(String filename) {
  var source = File(filename);
  var contents = source.readAsStringSync();
  run(contents);
}

void runPrompt() {}

void run(String source) {
  var scanner = Scanner(source);
  var tokens = scanner.scanTokens();
  tokens.forEach(print);
}

void main(List<String> arguments) {
  if (arguments.length > 1) {
    print("usage: azula [file]");
    exit(1);
  } else if (arguments.length == 1) {
    runFile(arguments[0]);
  } else {
    runPrompt();
  }
}
