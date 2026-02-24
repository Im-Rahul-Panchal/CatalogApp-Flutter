

typedef Calculator (int first, int second);

sum(int m, int n) {
  print("Result of Sum: ${m + n}");
}
sub(int m, int n) {
  print("Result of Sum: ${m - n}");
}

void main() {
  Calculator add = sum;
  Calculator min = sub;
  add(30, 20);
  min(30, 20);
  
  var a = 10;
  var b = 20; 
  var c = (a + b) * 2;
  print("Result of c: $c");
}