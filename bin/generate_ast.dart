import 'dart:io';

void defineAst(StringBuffer buf, String baseName, List<String> types) {
  // var buf = StringBuffer();

  var visitor = defineVisitor(baseName, types);
  buf.writeln("abstract class Visitor<R> {");
  buf.writeln(visitor);
  buf.writeln("}");

  buf.writeln("abstract class $baseName {");
  buf.writeln("R accept<R>(Visitor<R> visitor);");
  buf.writeln("}");

  for (var type in types) {
    var className = type.split(":")[0].trim();
    var fields = type.split(":")[1].trim();
    var text = defineType(baseName, className, fields);
    buf.writeln(text);
  }

  //print(buf.toString());
}

String defineType(String baseName, String className, String fieldList) {
  var buf = StringBuffer();
  // print(fieldList);
  buf.writeln("class $className extends $baseName {");

  var fields = fieldList.split(",");
  for (var field in fields) {
    buf.writeln("$field;");
  }

  buf.write("$className(");

  for (int i = 0; i < fields.length; i++) {
    var field = fields[i].trim().split(" ")[1];
    var name = (i == fields.length - 1) ? "this.$field" : "this.$field, ";
    buf.write(name);
  }
  buf.writeln(");");

  buf.writeln("@override");
  buf.writeln(
    "R accept<R>(Visitor<R> visitor) => visitor.visit$className$baseName(this);",
  );

  buf.writeln("}");
  return buf.toString();
}

String defineVisitor(String baseName, List<String> types) {
  var buf = StringBuffer();
  types.map((element) => element.split(":")[0].trim()).forEach((name) {
    buf.writeln("R visit$name$baseName($name ${baseName.toLowerCase()});");
  });
  return buf.toString();
}

void writeToFile(String name, String contents) {
  File(name).writeAsStringSync(contents);
}

void createAst(
  String filename,
  String baseName,
  List<String> types,
  List<String> dependencies,
) {
  var buffer = StringBuffer();
  for (var dependency in dependencies) {
    buffer.writeln("import 'package:azula/$dependency.dart';");
  }
  defineAst(buffer, baseName, types);
  writeToFile(filename, buffer.toString());
}

void main(List<String> args) {
  createAst(
    "lib/expr.dart",
    "Expr",
    [
      "Assign : Token name, Expr value",
      "Binary : Expr left, Token operator, Expr right",
      "Call : Expr callee, Token paren, List<Expr> arguments",
      "Grouping : Expr expresssion",
      "Literal : Object? value",
      "Logical : Expr left, Token operator, Expr right",
      "Unary : Token operator, Expr right",
      "Variable : Token name",
    ],
    ["token"],
  );
  createAst(
    "lib/stmt.dart",
    "Stmt",
    [
      "Expression : Expr expr",
      "Method : Token name, List<Token> params, List<Stmt> body",
      "Print : Expr expr",
      "Var : Token name, Expr? initializer",
      "Block : List<Stmt> statements",
      "If : Expr condition, Stmt thenBranch, Stmt? elseBranch",
      "While : Expr condition, Stmt body",
    ],
    ["token", "expr"],
  );
}
