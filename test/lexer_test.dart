import 'package:azula/azula.dart';
import 'package:azula/scanner.dart';
import 'package:azula/token.dart';
import 'package:test/test.dart';

List<Token> lex(String input) {
  return Scanner(input).scanTokens();
}

void main() {
  group("test lexer", () {
    test("should skip whitespaces and comments", () {
      final tokens = lex('''
      //This is a comment
      ident
      ''');
      expect(tokens[0].type, TokenType.Identifier);
      expect(tokens[0].line, 2);
    });

    test("should scan literals", () {
      final tokens = lex("10 true false");
      expect(tokens.map((element) => element.type).toList(), [
        TokenType.Number,
        TokenType.True,
        TokenType.False,
        TokenType.Eof,
      ]);

      expect(tokens[0].literal, 10.0);
    });

    test("should lex strings", () {
      final tokens = lex('"this is a string"');
      expect(tokens[0].type, TokenType.String);
    });
  });

  test("Should return error", () {
    final tokens = lex("日");
    expect(tokens[0].type, TokenType.Error);
  });
}
