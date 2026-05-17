import 'package:flutter_test/flutter_test.dart';

String validateInput(String input) {
  return input.isEmpty ? "Invalid" : "Valid";
}

void main() {
  test("Input validation test", () {
    expect(validateInput(""), "Invalid");
    expect(validateInput("Business"), "Valid");
  });
}
