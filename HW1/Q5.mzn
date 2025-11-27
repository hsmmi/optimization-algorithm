% ===== Currency arbitrage LP (total outflow caps) =====
enum C = { USD, EUR, GBP, JPY, KWD };

% rates: units of column currency per 1 unit of row currency
array[C,C] of float: R = array2d(
  C, C,
  [
    1.0,     0.769,   0.625,   105.0,    0.342,
    1/0.769, 1.0,     0.813,   137.0,    0.445,
    1/0.625, 1/0.813, 1.0,     169.0,    0.543,
    1/105.0, 1/137.0, 1/169.0, 1.0,      0.0032,
    1/0.342, 1/0.445, 1/0.543, 1/0.0032, 1.0
  ]
);

% total sell caps per currency, and initial holdings
array[C] of float: limit = [5e6, 3e6, 3.5e6, 100e6, 2.8e6];
array[C] of float: start = [5e6, 0.0, 0.0, 0.0, 0.0];

% decision vars
array[C,C] of var float: x;    % x[i,j] = amount of currency i sold for j (units of i)
array[C]    of var float: end_bal;

% no self-trade
constraint forall(i in C)( x[i,i] = 0.0 );

% nonnegativity
constraint forall(i,j in C)( x[i,j] >= 0.0 );

% *** total outflow cap per currency (NOT per edge) ***
constraint forall(i in C)(
  sum(j in C)( x[i,j] ) <= limit[i]
);

% flow balance per currency: start + inflows - outflows = end
constraint forall(i in C)(
  start[i]
  + sum(k in C)( R[k,i] * x[k,i] )
  - sum(k in C)( x[i,k] )
  = end_bal[i]
);

% no leftovers in non-USD
constraint forall(i in C where i != USD)( end_bal[i] = 0.0 );

solve maximize end_bal[USD];

% output
float: eps = 1e-6;
output
[
  "Final USD: ", show(fix(end_bal[USD])), "\n",
  "Trades (source units):\n"
]
++
[
  "  " ++ show(i) ++ " -> " ++ show(j) ++ " : " ++ show(fix(x[i,j])) ++ "\n"
  | i in C, j in C where fix(x[i,j]) > eps
];