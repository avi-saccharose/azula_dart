import 'package:azula/token.dart';
import 'package:azula/expr.dart';

abstract class Visitor<R> {
  R visitExpressionStmt(Expression stmt);
  R visitMethodStmt(Method stmt);
  R visitPrintStmt(Print stmt);
  R visitVarStmt(Var stmt);
  R visitBlockStmt(Block stmt);
  R visitIfStmt(If stmt);
  R visitWhileStmt(While stmt);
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

class Method extends Stmt {
  Token name;
  List<Token> params;
  List<Stmt> body;
  Method(this.name, this.params, this.body);
  @override
  R accept<R>(Visitor<R> visitor) => visitor.visitMethodStmt(this);
}

class Print extends Stmt {
  Expr expr;
  Print(this.expr);
  @override
  R accept<R>(Visitor<R> visitor) => visitor.visitPrintStmt(this);
}

class Var extends Stmt {
  Token name;
  Expr? initializer;
  Var(this.name, this.initializer);
  @override
  R accept<R>(Visitor<R> visitor) => visitor.visitVarStmt(this);
}

class Block extends Stmt {
  List<Stmt> statements;
  Block(this.statements);
  @override
  R accept<R>(Visitor<R> visitor) => visitor.visitBlockStmt(this);
}

class If extends Stmt {
  Expr condition;
  Stmt thenBranch;
  Stmt? elseBranch;
  If(this.condition, this.thenBranch, this.elseBranch);
  @override
  R accept<R>(Visitor<R> visitor) => visitor.visitIfStmt(this);
}

class While extends Stmt {
  Expr condition;
  Stmt body;
  While(this.condition, this.body);
  @override
  R accept<R>(Visitor<R> visitor) => visitor.visitWhileStmt(this);
}
