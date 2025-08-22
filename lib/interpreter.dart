import 'package:azula/expr.dart';
import 'package:azula/token.dart';

class Interpreter implements Visitor<Object?> {
  Object? evaluate(Expr expr) {
    return expr.accept(this);
  }

  @override
  Object? visitBinaryExpr(Binary expr) {
    final left = evaluate(expr.left);
    final right = evaluate(expr.right);

    switch (expr.operator.type) {
      case TokenType.Minus:
        return asNumber(left) - asNumber(right);
      case TokenType.Plus:
        if (left is double && right is double) {
          return asNumber(left) + asNumber(right);
        }
        if (left is String && right is String) {
          return "$left$right";
        }
      case TokenType.Slash:
        return asNumber(left) / asNumber(right);
      case TokenType.Star:
        return asNumber(left) * asNumber(right);
      default:
    }
  }

  @override
  Object? visitGroupingExpr(Grouping expr) {
    return evaluate(expr.expresssion);
  }

  @override
  Object? visitLiteralExpr(Literal expr) {
    return expr.value;
  }

  @override
  Object? visitUnaryExpr(Unary expr) {
    final right = evaluate(expr.right);

    switch (expr.operator.type) {
      case TokenType.Minus:
        return -(asNumber(right));
      case TokenType.Bang:
        return isTruthy(right);
      default:
    }
    return null;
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

  double asNumber(Object? value) {
    return value as double;
  }
}
