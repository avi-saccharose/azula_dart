import 'dart:io';

import 'package:azula/ast_printer.dart';
import 'package:azula/interpreter.dart';
import 'package:azula/parser.dart';
import 'package:azula/scanner.dart';

class Azula {
  bool hadError = false;
  bool hadRuntimeError = false;

  void runFile(String filename) {
    var source = File(filename);
    var contents = source.readAsStringSync();
    run(contents);
    if (hadError) {
      exit(61);
    }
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
    hadError = scanner.hadError;
    var interpreter = Interpreter();
    //   tokens.forEach(print);
    var parser = Parser(tokens);
    var expr = parser.parse();
    if (hadError || expr == null) return;
    // print(AstPrinter().print(expr!));
    interpreter.interpret(expr);
  }
}
