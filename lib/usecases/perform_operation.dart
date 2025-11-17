class PerformOperation {
  double call(double a, double b, String operator) {
    switch (operator) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '*':
        return a * b;
      case '/':
        if (b == 0) {
          throw Exception('Division by zero');
        } else {
          return a / b;
        }
      default:
        throw Exception('Invalid operator');
    }
  }
}
