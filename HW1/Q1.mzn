int: TOTAL = 1000;

var 0..TOTAL: A;
var 0..TOTAL: B;
var 0..TOTAL: C;

constraint A + B + C == TOTAL;
constraint 9*A + 8*B + 4*C <= 7000;
constraint 3*C >= TOTAL;

solve minimize 30*A + 40*B + 60*C;

output [
  "A = ", show(A), " sqm\n",
  "B = ", show(B), " sqm\n",
  "C = ", show(C), " sqm\n",
  "Installation cost = ", show(30*A + 40*B + 60*C), "\n",
  "Cleaning cost = ", show(9*A + 8*B + 4*C), "\n"
];