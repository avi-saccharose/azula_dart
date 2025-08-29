import 'package:azula/token.dart';

abstract class ExprVisitor<R> {
  R visitBinaryExpr(Binary expr);
  R visitGroupingExpr(Grouping expr);
  R visitLiteralExpr(Literal expr);
  R visitUnaryExpr(Unary expr);
}

abstract class Expr {
  R accept<R>(ExprVisitor<R> visitor);
}

class Binary extends Expr {
  Expr left;
  Token operator;
  Expr right;
  Binary(this.left, this.operator, this.right);
  @override
  R accept<R>(ExprVisitor<R> visitor) => visitor.visitBinaryExpr(this);
}

class Grouping extends Expr {
  Expr expresssion;
  Grouping(this.expresssion);
  @override
  R accept<R>(ExprVisitor<R> visitor) => visitor.visitGroupingExpr(this);
}

class Literal extends Expr {
  Object? value;
  Literal(this.value);
  @override
  R accept<R>(ExprVisitor<R> visitor) => visitor.visitLiteralExpr(this);
}

class Unary extends Expr {
  Token operator;
  Expr right;
  Unary(this.operator, this.right);
  @override
  R accept<R>(ExprVisitor<R> visitor) => visitor.visitUnaryExpr(this);
}

abstract class StmtVisitor<R> {
  R visitExpressionStmt(Expression stmt);
  R visitPrintStmt(Print stmt);
}

abstract class Stmt {
  R accept<R>(StmtVisitor<R> visitor);
}

class Expression extends Stmt {
  Expr expr;
  Expression(this.expr);
  @override
  R accept<R>(StmtVisitor<R> visitor) => visitor.visitExpressionStmt(this);
}

class Print extends Stmt {
  Expr expr;
  Print(this.expr);
  @override
  R accept<R>(StmtVisitor<R> visitor) => visitor.visitPrintStmt(this);
}
