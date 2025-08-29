import 'package:azula/expr.dart';
import 'package:azula/stmt.dart' as stmt;
import 'package:azula/token.dart';
import 'package:azula/error.dart' as Error;

class Parser {
  final List<Token> tokens;
  int current = 0;

  Parser(this.tokens);

  Expr? parse() {
    try {
      return expression();
    } catch (e) {
      return null;
    }
  }

  Token advance() {
    if (!isAtEnd()) current++;
    return previous();
  }

  bool check(TokenType type) {
    if (isAtEnd()) return false;
    return peek().type == type;
  }

  Expr expression() {
    return equality();
  }

  stmt.Stmt statement() {
    if (match([TokenType.Print])) {
      return printStatement();
    }
    return expressionStatement();
  }

  stmt.Stmt printStatement() {
    var expr = expression();
    consume(TokenType.Semicolon, "Expected ';' after value");
    return stmt.Print(expr);
  }

  stmt.Stmt expressionStatement() {
    var expr = expression();
    consume(TokenType.Semicolon, "Expected ';' after expression");
    return stmt.Expression(expr);
  }

  Expr equality() {
    var expr = comparison();
    while (match([TokenType.EqualEqual, TokenType.BangEqual])) {
      var op = previous();
      var right = comparison();
      expr = Binary(expr, op, right);
    }
    return expr;
  }

  Expr comparison() {
    var expr = term();
    while (match([
      TokenType.Less,
      TokenType.LessEqual,
      TokenType.Greater,
      TokenType.GreaterEqual,
    ])) {
      var op = previous();
      var right = term();
      expr = Binary(expr, op, right);
    }
    return expr;
  }

  Expr term() {
    var expr = factor();
    while (match([TokenType.Plus, TokenType.Minus])) {
      var op = previous();
      var right = factor();
      expr = Binary(expr, op, right);
    }
    return expr;
  }

  Expr factor() {
    var expr = unary();
    while (match([TokenType.Star, TokenType.Slash])) {
      var op = previous();
      var right = unary();
      expr = Binary(expr, op, right);
    }
    return expr;
  }

  Expr unary() {
    if (match([TokenType.Bang, TokenType.Minus])) {
      var op = previous();
      var right = unary();
      return Unary(op, right);
    }
    return primary();
  }

  Expr primary() {
    if (match([TokenType.True])) return Literal(true);
    if (match([TokenType.False])) return Literal(false);
    if (match([TokenType.Nil])) return Literal(null);

    if (match([TokenType.String, TokenType.Number])) {
      return Literal(previous().literal);
    }

    if (match([TokenType.LeftParen])) {
      var expr = expression();
      consume(TokenType.RightParen, "Expect ')' after expression");
      return Grouping(expr);
    }
    throw error(peek(), "Expected expression ${peek().type}");
  }

  bool isAtEnd() {
    return peek().type == TokenType.Eof;
  }

  bool match(List<TokenType> types) {
    for (var type in types) {
      if (check(type)) {
        advance();
        return true;
      }
    }
    return false;
  }

  Token consume(TokenType type, String message) {
    if (check(type)) return advance();
    throw error(peek(), message);
  }

  Token peek() {
    return tokens[current];
  }

  Token previous() {
    return tokens[current - 1];
  }

  ParserError error(Token token, String message) {
    if (token.type == TokenType.Eof) {
      Error.report(token.line, " at end", message);
    } else {
      Error.report(token.line, " at '${token.lexme}'", message);
    }
    return ParserError();
  }
}

class ParserError implements Exception {}
