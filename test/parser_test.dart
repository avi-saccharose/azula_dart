import 'package:azula/azula.dart';
import 'package:azula/expr.dart';
import 'package:azula/parser.dart';
import 'package:azula/scanner.dart';
import 'package:azula/stmt.dart';
import 'package:test/test.dart';

List<Stmt> parse(String input) {
  var tokens = Scanner(input).scanTokens();
  var parser = Parser(tokens);
  var result = parser.parse();
  return result;
}

void main() {
  group("test parser", () {
    test("should parse expression", () {
      var result = parse("1 + 2");
      //           expect(result, Binary(, operator, right));
    });
  });
}
