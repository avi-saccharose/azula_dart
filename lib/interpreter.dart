import 'dart:collection';

import 'package:azula/expr.dart' as expr;
import 'package:azula/stmt.dart' as stmt;
import 'package:azula/token.dart';
import 'package:azula/error.dart' as Error;

class Environment {
  final Map<String, Object?> values = {};

  Object? get(Token name) {
    if (values.containsKey(name.lexme)) {
      return values[name.lexme];
    }
    throw RuntimeException(name, "Undefined variable '${name.lexme}'");
  }

  void define(String name, Object? value) {
    values[name] = value;
  }
}

class Interpreter implements expr.Visitor<Object?>, stmt.Visitor<Object?> {
  Environment environment = Environment();
  void interpret(List<stmt.Stmt> statements) {
    try {
      for (var statement in statements) {
        execute(statement);
      }
    } catch (err) {
      Error.runtimeError(err as RuntimeException);
    }
  }

  Object? evaluate(expr.Expr expr) {
    return expr.accept(this);
  }

  void execute(stmt.Stmt statement) {
    statement.accept(this);
  }

  @override
  void visitExpressionStmt(stmt.Expression stmt) {
    evaluate(stmt.expr);
  }

  @override
  void visitPrintStmt(stmt.Print stmt) {
    var result = evaluate(stmt.expr);
    print(result ?? "nil");
  }

  @override
  Object? visitVarStmt(stmt.Var stmt) {
    Object? value;
    if (stmt.initializer != null) {
      value = evaluate(stmt.initializer!);
    }
    environment.define(stmt.name.lexme, value);
    return null;
  }

  @override
  Object? visitAssignExpr(expr.Assign expr) {
    // TODO: implement visitAssignExpr
    throw UnimplementedError();
  }

  @override
  Object? visitBinaryExpr(expr.Binary expr) {
    final left = evaluate(expr.left);
    final right = evaluate(expr.right);

    switch (expr.operator.type) {
      case TokenType.Minus:
        checkNumberOperands(expr.operator, left, right);
        return asNumber(left) - asNumber(right);
      case TokenType.Plus:
        if (left is double && right is double) {
          return asNumber(left) + asNumber(right);
        }
        if (left is String && right is String) {
          return "$left$right";
        }
        throw RuntimeException(
          expr.operator,
          "Operands must be two numbers or string",
        );
      case TokenType.Slash:
        checkNumberOperands(expr.operator, left, right);
        return asNumber(left) / asNumber(right);
      case TokenType.Star:
        checkNumberOperands(expr.operator, left, right);
        return asNumber(left) * asNumber(right);
      case TokenType.Greater:
        checkNumberOperands(expr.operator, left, right);
        return asNumber(left) > asNumber(right);
      case TokenType.GreaterEqual:
        checkNumberOperands(expr.operator, left, right);
        return asNumber(left) >= asNumber(right);
      case TokenType.Less:
        checkNumberOperands(expr.operator, left, right);
        return asNumber(left) < asNumber(right);
      case TokenType.LessEqual:
        checkNumberOperands(expr.operator, left, right);
        return asNumber(left) <= asNumber(right);
      case TokenType.BangEqual:
        return !isEqual(left, right);
      case TokenType.EqualEqual:
        return isEqual(left, right);
      default:
    }
  }

  @override
  Object? visitGroupingExpr(expr.Grouping expr) {
    return evaluate(expr.expresssion);
  }

  @override
  Object? visitLiteralExpr(expr.Literal expr) {
    return expr.value;
  }

  @override
  Object? visitUnaryExpr(expr.Unary expr) {
    final right = evaluate(expr.right);

    switch (expr.operator.type) {
      case TokenType.Minus:
        checkNumberOperand(expr.operator, right);
        return -(asNumber(right));
      case TokenType.Bang:
        return isTruthy(right);
      default:
    }
    return null;
  }

  @override
  Object? visitVariableExpr(expr.Variable expr) {
    return environment.get(expr.name);
  }

  void checkNumberOperand(Token operator, Object? object) {
    if (object is double) return;
    throw RuntimeException(operator, "Operand must be a number");
  }

  void checkNumberOperands(Token operator, Object? left, Object? right) {
    if (left is double && right is double) return;
    throw RuntimeException(operator, "Operands must be a numbers");
  }

  bool isTruthy(Object? obj) {
    switch (obj) {
      case (bool value):
        return value;
      case null:
        return false;
      default:
        return true;
    }
  }

  bool isEqual(Object? left, Object? right) {
    if (left == null && right == null) return true;
    if (left == null) return true;
    return left == right;
  }

  double asNumber(Object? value) {
    return value as double;
  }
}

class RuntimeException implements Exception {
  final Token token;
  final String message;
  RuntimeException(this.token, this.message);

  @override
  String toString() {
    return message.toString();
  }
}
