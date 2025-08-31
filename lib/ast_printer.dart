import 'package:azula/expr.dart';

class AstPrinter implements Visitor<String> {
  String print(Expr expr) {
    return expr.accept(this);
  }

  @override
  String visitAssignExpr(Assign expr) {
    // TODO: implement visitAssignExpr
    throw UnimplementedError();
  }

  @override
  String visitBinaryExpr(Binary expr) {
    return parenthesize(expr.operator.lexme, [expr.left, expr.right]);
  }

  @override
  String visitGroupingExpr(Grouping expr) {
    return parenthesize("group", [expr.expresssion]);
  }

  @override
  String visitLiteralExpr(Literal expr) {
    //if (expr.value == null) return "nil";
    return expr.value.toString();
  }

  @override
  String visitVariableExpr(Variable expr) {
    // TODO: implement visitVariableExpr
    throw UnimplementedError();
  }

  @override
  String visitUnaryExpr(Unary expr) {
    return parenthesize(expr.operator.lexme, [expr.right]);
  }

  String parenthesize(String name, List<Expr> exprs) {
    var buf = StringBuffer();
    buf.write("($name");

    for (var expr in exprs) {
      buf.write(" ");
      buf.write(expr.accept(this));
    }
    buf.write(")");
    return buf.toString();
  }
}
