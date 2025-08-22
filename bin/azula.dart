import 'dart:io';

import 'package:azula/ast_printer.dart';
import 'package:azula/interpreter.dart';
import 'package:azula/parser.dart';
import 'package:azula/scanner.dart';

void runFile(String filename) {
  var source = File(filename);
  var contents = source.readAsStringSync();
  run(contents);
}

void runPrompt() {
  while (true) {
    stdout.write("> ");
    final input = stdin.readLineSync() ?? "";
    print(input.length);
    run(input);
  }
}

void run(String source) {
  var scanner = Scanner(source);
  var tokens = scanner.scanTokens();
  tokens.forEach(print);
  var parser = Parser(tokens);
  var expr = parser.parse();
  print(AstPrinter().print(expr!));
  print(Interpreter().evaluate(expr));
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
