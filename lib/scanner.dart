import 'package:azula/error.dart';
import 'package:azula/token.dart';

class Scanner {
  String source;
  List<Token> tokens = [];
  int start = 0;
  int current = 0;
  int line = 1;
  Scanner(this.source);

  bool isAtEnd() {
    return current >= source.length;
  }

  String advance() {
    return source[current++];
  }

  void addToken(TokenType type, [Object? literal]) {
    var text = source.substring(start, current);
    tokens.add(Token(type, text, literal, line));
  }

  List<Token> scanTokens() {
    while (!isAtEnd()) {
      start = current;
      scanToken();
    }
    tokens.add(Token(TokenType.Eof, "", null, line));
    return tokens;
  }

  void scanToken() {
    var c = advance();
    switch (c) {
      case '(':
        addToken(TokenType.LeftParen);
        break;
      case ')':
        addToken(TokenType.RightParen);
        break;
      case '{':
        addToken(TokenType.LeftBrace);
        break;
      case '}':
        addToken(TokenType.RightBrace);
        break;
      case ',':
        addToken(TokenType.Comma);
        break;
      case '.':
        addToken(TokenType.Dot);
        break;
      case '-':
        addToken(TokenType.Minus);
        break;
      case '+':
        addToken(TokenType.Plus);
        break;
      case ';':
        addToken(TokenType.Semicolon);
        break;
      case '*':
        addToken(TokenType.Star);
        break;
      default:
        error(line, "Unexpected character");
        break;
    }
  }

  bool match(String character) {
    if (isAtEnd()) return false;
    if (source[current] != character) return false;
    current++;
    return true;
  }
}
