import 'package:azula/token.dart';
import 'package:azula/expr.dart';
abstract class Visitor<R> {
R visitExpressionStmt(Expression stmt);
R visitPrintStmt(Print stmt);
R visitVarStmt(Var stmt);
R visitBlockStmt(Block stmt);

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

