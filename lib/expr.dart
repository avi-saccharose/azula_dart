import 'package:azula/token.dart';
abstract class Visitor<R> {
R visitAssignExpr(Assign expr);
R visitBinaryExpr(Binary expr);
R visitGroupingExpr(Grouping expr);
R visitLiteralExpr(Literal expr);
R visitUnaryExpr(Unary expr);
R visitVariableExpr(Variable expr);

}
abstract class Expr {
R accept<R>(Visitor<R> visitor);
}
class Assign extends Expr {
Token name;
 Expr value;
Assign(this.name, this.value);
@override
R accept<R>(Visitor<R> visitor) => visitor.visitAssignExpr(this);
}

class Binary extends Expr {
Expr left;
 Token operator;
 Expr right;
Binary(this.left, this.operator, this.right);
@override
R accept<R>(Visitor<R> visitor) => visitor.visitBinaryExpr(this);
}

class Grouping extends Expr {
Expr expresssion;
Grouping(this.expresssion);
@override
R accept<R>(Visitor<R> visitor) => visitor.visitGroupingExpr(this);
}

class Literal extends Expr {
Object? value;
Literal(this.value);
@override
R accept<R>(Visitor<R> visitor) => visitor.visitLiteralExpr(this);
}

class Unary extends Expr {
Token operator;
 Expr right;
Unary(this.operator, this.right);
@override
R accept<R>(Visitor<R> visitor) => visitor.visitUnaryExpr(this);
}

class Variable extends Expr {
Token name;
Variable(this.name);
@override
R accept<R>(Visitor<R> visitor) => visitor.visitVariableExpr(this);
}

