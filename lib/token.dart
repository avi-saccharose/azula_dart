// ignore_for_file: constant_identifier_names

enum TokenType {
  LeftParen,
  RightParen,
  LeftBrace,
  RightBrace,
  Comma,
  Dot,
  Minus,
  Plus,
  Semicolon,
  Slash,
  Star,

  Bang,
  BangEqual,
  Equal,
  EqualEqual,
  Greater,
  GreaterEqual,
  Less,
  LessEqual,

  Identifier,
  String,
  Number,

  And,
  Class,
  Else,
  False,
  Def,
  For,
  If,
  Nil,
  Or,
  Print,
  Return,
  Super,
  This,
  True,
  Var,
  While,

  Error,
  Eof,
}

class Token {
  final TokenType type;
  final String lexme;
  final Object? literal;
  final int line;
  Token(this.type, this.lexme, this.literal, this.line);

  @override
  String toString() {
    return "$type $lexme $literal";
  }
}
