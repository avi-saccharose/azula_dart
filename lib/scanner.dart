import 'dart:collection';

import 'package:azula/azula.dart';
import 'package:azula/error.dart';
import 'package:azula/token.dart';

class Scanner {
  static final HashMap<String, TokenType> keywords = HashMap.from({
    "and": TokenType.And,
    "class": TokenType.Class,
    "else": TokenType.Else,
    "false": TokenType.False,
    "def": TokenType.Def,
    "for": TokenType.For,
    "if": TokenType.If,
    "nil": TokenType.Nil,
    "or": TokenType.Or,
    "print": TokenType.Print,
    "return": TokenType.Return,
    "super": TokenType.Super,
    "this": TokenType.This,
    "true": TokenType.True,
    "var": TokenType.Var,
    "while": TokenType.While,
  });

  final String source;
  List<Token> tokens = [];
  int start = 0;
  int current = 0;
  int line = 1;
  bool hadError = false;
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
    if (isAtEnd()) return;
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
      case '!':
        addToken(match('=') ? TokenType.BangEqual : TokenType.Bang);
        break;
      case '=':
        addToken(match('=') ? TokenType.EqualEqual : TokenType.Equal);
        break;
      case '<':
        addToken(match('=') ? TokenType.LessEqual : TokenType.Less);
        break;
      case '>':
        addToken(match('=') ? TokenType.GreaterEqual : TokenType.Greater);
        break;
      case '/':
        if (match('/')) {
          while (peek() != '\n' && !isAtEnd()) {
            advance();
          }
        } else {
          addToken(TokenType.Slash);
        }
        break;
      case ' ':
      case '\t':
      case '\r':
        break;
      case '\n':
        line++;
        break;
      case '"':
        string();
        break;
      default:
        if (isDigit(c)) {
          number();
        } else if (isAlpha(c)) {
          identifier();
        } else {
          error(line, "Unexpected character");
          hadError = true;
          addToken(TokenType.Error);
        }

        break;
    }
  }

  void identifier() {
    while (isAlphaNumeric(peek())) {
      advance();
    }
    var text = source.substring(start, current);
    var type = keywords[text] ?? TokenType.Identifier;
    addToken(type);
  }

  void number() {
    while (isDigit(peek())) {
      advance();
    }

    if (peek() == '.' && isDigit(peekNext())) {
      advance();
      while (isDigit(peek())) {
        advance();
      }
    }
    double number = double.parse(source.substring(start, current));
    addToken(TokenType.Number, number);
  }

  void string() {
    while (peek() != '"' && !isAtEnd()) {
      if (peek() == '\n') line++;
      advance();
    }
    if (isAtEnd()) {
      error(line, "Unterminated string");
      hadError = true;
      return;
    }
    advance();
    String string = source.substring(start + 1, current - 1);
    addToken(TokenType.String, string);
  }

  String? peek() {
    if (isAtEnd()) return null;
    return source[current];
  }

  String? peekNext() {
    if (current + 1 >= source.length) return null;
    return source[current + 1];
  }

  bool isDigit(String? character) {
    return character?.contains(RegExp(r'[0-9]')) ?? false;
  }

  bool isAlpha(String? character) {
    return character?.contains(RegExp(r'[a-zA-Z_]')) ?? false;
  }

  bool isAlphaNumeric(String? character) {
    return isAlpha(character) || isDigit(character);
  }

  bool match(String character) {
    if (isAtEnd()) return false;
    if (source[current] != character) return false;
    current++;
    return true;
  }
}
