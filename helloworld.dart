

typedef Calculator = Function(int first, int second);

void sum(int m, int n) {
  print("Result of Sum: ${m + n}");
}
void sub(int m, int n) {
  print("Result of Sum: ${m - n}");
}

void main() {
  Calculator add = sum;
  Calculator min = sub;
  add(30, 20);
  min(30, 20);

  var a = 10;
  double b = 40; 
  var c = (a + b) * 2;
  print("Result of c: $c");

  double pi = 3.14;
  bool isFlutterFun = true;
  num score = 95.5;

  var dynamicVariable = "I can be anything!";
  const pie = 3.14159;
  final currentTime = DateTime.now();
  
  print("Current Time: $currentTime");
  print("Value of pie: $pie");
  print("Value of dynamicVariable: $dynamicVariable");

}