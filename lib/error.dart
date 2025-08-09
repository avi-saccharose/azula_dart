void error(int line, String message) {
  report(line, "", message);
}

void report(int line, String where, String message) {
  print("[line $line] Error$where : $message");
}
