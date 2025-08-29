import 'package:azula/expr.dart';

abstract class Visitor<R> {
  R visitExpressionStmt(Expression stmt);
  R visitPrintStmt(Print stmt);
}

abstract class Stmt {
  R accept<R>(Visitor<R> visitor);
}

class Expression extends Stmt {
  Expr expr;
  Expression(this.expr);
  @override
  R accept<R>(Visitor<R> visitor) => visitor.visitExpressionStmt(this);
}

class Print extends Stmt {
  Expr expr;
  Print(this.expr);
  @override
  R accept<R>(Visitor<R> visitor) => visitor.visitPrintStmt(this);
}
