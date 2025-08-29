import 'dart:io';

import 'package:azula/azula.dart';

void main(List<String> arguments) {
  var compiler = Azula();
  if (arguments.length > 1) {
    print("usage: azula [file]");
    exit(1);
  } else if (arguments.length == 1) {
    compiler.runFile(arguments[0]);
  } else {
    compiler.runPrompt();
  }
}
