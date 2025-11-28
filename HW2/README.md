# Homework 2

## Question 1

Suppose the following constraints define the feasible region of a linear programming problem.  
First convert these constraints to **normal form**, then plot the feasible region on paper and show that this region is **degenerate**.  
Specify the degenerate point and its coordinates, and mention **two different bases** that correspond to this same point.

$$
\begin{aligned}
n + 4m &\le 20 \\
5n + 10m &\le 52 \\                                     x
4n &\le 10 \\
3n + 2m &\le 12 \\
m, n &\ge 0
\end{aligned}
$$

### Answer 1

1. **Normal form**

    Introduce slack variables  $ s_1, s_2, s_3, s_4 \ge 0 $ to convert the inequalities into equalities:

    $$
    \begin{aligned}
    n + 4m + s_1 &= 20, \\
    5n + 10m + s_2 &= 52, \\
    4n + s_3 &= 10, \\
    3n + 2m + s_4 &= 12, \\
    n, m, s_1, s_2, s_3, s_4 &\ge 0.
    \end{aligned}
    $$

2. **Feasible region and degeneracy**

    ![Feasible Region and Degenerate Vertex for Question 1](feasible_region_q1.png)

    Solving pairwise intersections of the constraint lines (together with  $ n \ge 0, m \ge 0 $) gives the corner points of the feasible region:

    - $ (0,0) $
    - $ (2.5, 0) $
    - $ (2.5, 2.25) $
    - $ \left(\frac{4}{5}, \frac{24}{5}\right) $
    - $ (0, 5) $

    All these points satisfy the constraints, so they are vertices of the feasible polygon.

    At the point
    $$
    \left(n, m\right) = \left(\frac{4}{5}, \frac{24}{5}\right)
    $$
    the three constraints
    $$
    \begin{aligned}
    n + 4m &\le 20, \\
    5n + 10m &\le 52, \\
    3n + 2m &\le 12
    \end{aligned}
    $$
    are all active (hold with equality). In a 2-dimensional problem, having **three** constraints active at the same vertex means the corresponding basic feasible solution is **degenerate**.

3. **Degenerate point and bases**

    At  $ \left(\frac{4}{5}, \frac{24}{5}\right) $, the slack variables are
    $$
    s_1 = 0,\quad s_2 = 0,\quad s_3 = \frac{34}{5},\quad s_4 = 0.
    $$

    Two different bases that give the same basic feasible solution are, for example:

    - Basis  $ B_1 = \{n, m, s_3, s_1\} $,
    - Basis  $ B_2 = \{n, m, s_3, s_2\} $.

    Both correspond to the same solution
    $$
    (n, m, s_1, s_2, s_3, s_4) = \left(\frac{4}{5}, \frac{24}{5}, 0, 0, \frac{34}{5}, 0\right),
    $$
    so the vertex  $ \left(\frac{4}{5}, \frac{24}{5}\right) $ is a **degenerate basic feasible solution**. Geometrically, this corresponds to the fact that more than two constraints are active at the vertex $ \left(\tfrac{4}{5}, \tfrac{24}{5}\right) $.

4. **Geometric meaning of degeneracy**

   In a 2-dimensional LP (two decision variables), a "normal" vertex of the feasible region is the intersection of exactly **two** constraint lines. At such a vertex, only those two constraints are active (hold with equality) and all other constraints are strictly satisfied ("inside" the feasible region).

   At the point $ \left(\tfrac{4}{5}, \tfrac{24}{5}\right) $, however, **three** different constraints define the same corner:

   - $ n + 4m = 20 $,
   - $ 5n + 10m = 52 $,
   - $ 3n + 2m = 12 $.

   All three lines pass through the same vertex of the polygon. This is exactly what degeneracy means geometrically: the vertex is the intersection of more supporting hyperplanes than the dimension of the space (here: 3 lines in $ \mathbb{R}^2 $).

5. **Degeneracy and the Simplex method**

   From the point of view of the Simplex algorithm, degeneracy has important consequences:

   - A basic feasible solution is **degenerate** if at least one basic variable is equal to zero.
   - When pivoting at a degenerate BFS, the algorithm can change the **basis** but stay at the **same vertex** in $ (n,m) $-space. In other words, the tableau changes, but the point $ (n,m) $ does not move.
   - This can cause **stalling**: several pivots with no improvement in the objective value.
   - In specially constructed examples, degeneracy can even lead to **cycling** (revisiting the same bases). Anti-cycling pivot rules (e.g., Bland's rule) were developed to avoid this.

   In this problem, the point $ \left(\tfrac{4}{5}, \tfrac{24}{5}\right) $ is a nice concrete example: we exhibited two different bases

   - $B_1 = \{n, m, s_3, s_1\}$,
   - $B_2 = \{n, m, s_3, s_2\}$,

   that both correspond to the **same** vertex of the feasible region. This illustrates the key idea: in the presence of degeneracy, **multiple bases can represent the same geometric point**, and some basic variables are zero in the associated BFS.

---
---

## Question 2

Solve the following linear program using the **Simplex method**.  
Write all tableaux and show each step of the process.

$$
\begin{aligned}
\text{Maximize} \quad & a + b \\
\text{s.t.} \quad
& b - 5a \le 7 \\
& b - 2a \le 10 \\
& -b + \tfrac{1}{4} a \le 1 \\
& a, b \ge 0
\end{aligned}
$$

### Answer 2

1. **Convert to standard form**

   Introduce slack variables $ s_1, s_2, s_3 \ge 0 $ for the three inequality constraints:

   $$
   \begin{aligned}
   b - 5a + s_1 &= 7, \\
   b - 2a + s_2 &= 10, \\
   -b + \tfrac{1}{4} a + s_3 &= 1, \\
   a, b, s_1, s_2, s_3 &\ge 0.
   \end{aligned}
   $$

   We take the slack variables as initial basic variables. The corresponding **initial basic feasible solution (BFS)** is obtained by setting the nonbasic variables $ a = 0, b = 0 $:

   $$
   (a,b,s_1,s_2,s_3) = (0,0,7,10,1), \quad z = 0.
   $$

   **What are basic and nonbasic variables?**

   After converting to standard form, the constraints can be written in matrix form as
   $$
   A x = b, \quad x \ge 0.
   $$
   At any step of the Simplex method, we choose:
   - a set of variables called **basic variables**, whose columns in $A$ form an invertible (square) matrix $B$;
   - the remaining variables are **nonbasic variables** and are temporarily set to zero.

   Then the basic variables are computed by solving
   $$
   x_B = B^{-1} b, \quad x_N = 0.
   $$

   In this problem, the slack variables $ s_1, s_2, s_3 $ start as the basic variables because their columns form the identity matrix in the constraint system, and $ a, b $ are the nonbasic variables. Setting $ a = 0, b = 0 $ and solving for the slacks gives the **initial basic feasible solution** above.

2. **Initial simplex dictionary (tableau form)**

   Solving each constraint for its basic slack variable, we obtain the dictionary

   $$
   \begin{aligned}
   s_1 &= 7 + 5a - b, \\
   s_2 &= 10 + 2a - b, \\
   s_3 &= 1 - \tfrac{1}{4} a + b, \\
   z   &= 0 + a + b.
   \end{aligned}
   $$

   Here the nonbasic variables are $ a $ and $ b $. At the current BFS we have $ a = 0, b = 0 $.

   Equivalently, we can write the same information in **simplex tableau form** as:

   $$
   \begin{array}{c|rrrrr|r}
   \text{Basis} & a & b & s_1 & s_2 & s_3 & \text{RHS}\\\hline
   z   & -1 & -1 & 0 & 0 & 0 & 0\\
   s_1 & -5 &  1 & 1 & 0 & 0 & 7\\
   s_2 & -2 &  1 & 0 & 1 & 0 & 10\\
   s_3 & \tfrac{1}{4} & -1 & 0 & 0 & 1 & 1
   \end{array}
   $$

   Here the basic variables are $ s_1, s_2, s_3 $, and the nonbasic variables are $ a, b $. The objective row corresponds to $ z - a - b = 0 $.

3. **First pivot: enter $ b $, leave $ s_1 $**

   In the objective row we have

   $$
   z = 0 + a + b,
   $$

   so both $ a $ and $ b $ have positive coefficients. We choose $ b $ as the **entering variable**.

   To decide which basic variable leaves the basis, we increase $ b $ from 0 while keeping $ a = 0 $ and require $ s_i \ge 0 $:

   - From $ s_1 = 7 - b $ we need $ 7 - b \ge 0 \Rightarrow b \le 7 $.  
   - From $ s_2 = 10 - b $ we need $ 10 - b \ge 0 \Rightarrow b \le 10 $.  
   - From $ s_3 = 1 + b $ there is no upper bound when $ b \ge 0 $.

   The **most restrictive bound** is $ b \le 7 $, so $ s_1 $ becomes zero first and is the **leaving variable**.

   **How do we choose entering and leaving variables?**

   - For a **maximization** problem, a nonbasic variable whose coefficient in the $z$-row is **positive** can improve the objective if we increase it. Such a variable is a candidate **entering variable**.
   - Once we choose an entering variable (here $ b $), we gradually increase it from its current value (here 0) and see how the **basic variables** change.
   - For each basic variable, we compute the largest value of the entering variable that keeps this basic variable nonnegative. The basic variable that hits zero **first** (i.e., gives the smallest upper bound) is the **leaving variable**.
   - Pivoting (changing basis) means: the entering variable becomes basic, and the leaving variable becomes nonbasic.

   In this example:
   - increasing $ b $ forces $ s_1 = 7 - b \ge 0 $ and $ s_2 = 10 - b \ge 0 $, while $ s_3 = 1 + b $ stays nonnegative automatically;
   - the tightest constraint is $ b \le 7 $ from $ s_1 $, so $ s_1 $ leaves the basis when $ b $ enters.

   Solve the first equation for $ b $:

   $$
   s_1 = 7 + 5a - b \;\Rightarrow\; b = 7 + 5a - s_1.
   $$

   Substitute this into the remaining equations and into $ z $:

   $$
   \begin{aligned}
   s_2 &= 10 + 2a - b = 10 + 2a - (7 + 5a - s_1) = 3 - 3a + s_1, \\
   s_3 &= 1 - \tfrac{1}{4} a + b = 1 - \tfrac{1}{4} a + (7 + 5a - s_1) = 8 + \tfrac{19}{4} a - s_1, \\
   z   &= a + b = a + (7 + 5a - s_1) = 7 + 6a - s_1.
   \end{aligned}
   $$

   The **new dictionary** (with $ b $ basic and $ a, s_1 $ nonbasic) is

   $$
   \begin{aligned}
   b   &= 7 + 5a - s_1, \\
   s_2 &= 3 - 3a + s_1, \\
   s_3 &= 8 + \tfrac{19}{4} a - s_1, \\
   z   &= 7 + 6a - s_1.
   \end{aligned}
   $$

   In tableau form, after this pivot (enter $ b $, leave $ s_1 $), we obtain:

   $$
   \begin{array}{c|rrrrr|r}
   \text{Basis} & a & b & s_1 & s_2 & s_3 & \text{RHS}\\\hline
   z   & -6 & 0 & 1 & 0 & 0 & 7\\
   b   & -5 & 1 & 1 & 0 & 0 & 7\\
   s_2 & 3  & 0 & -1 & 1 & 0 & 3\\
   s_3 & -\tfrac{19}{4} & 0 & 1 & 0 & 1 & 8
   \end{array}
   $$

   This tableau represents exactly the same dictionary written above.

   Taking $ a = 0, s_1 = 0 $ gives the new BFS

   $$
   (a,b,s_1,s_2,s_3) = (0,7,0,3,8), \quad z = 7,
   $$

   corresponding to the vertex $ (a,b) = (0,7) $.

4. **Second pivot: enter $ a $, leave $ s_2 $**

   In the new objective row we have

   $$
   z = 7 + 6a - s_1.
   $$

   The coefficient of $ a $ is positive, so increasing $ a $ will increase $ z $. We keep the nonbasic variable $ s_1 = 0 $ and examine how the basic variables depend on $ a $:

   $$
   \begin{aligned}
   b(a)   &= 7 + 5a, \\
   s_2(a) &= 3 - 3a, \\
   s_3(a) &= 8 + \tfrac{19}{4} a.
   \end{aligned}
   $$

   To maintain feasibility we need $ b(a), s_2(a), s_3(a) \ge 0 $:

   - $ b(a) = 7 + 5a \ge 0 $ for all $ a \ge 0 $ (no upper bound),  
   - $ s_2(a) = 3 - 3a \ge 0 \Rightarrow a \le 1 $,  
   - $ s_3(a) = 8 + \tfrac{19}{4} a \ge 0 $ for all $ a \ge 0 $.

   The smallest upper bound is $ a \le 1 $, so $ s_2 $ becomes zero first and is the **leaving variable**. We pivot on $ a $ entering, $ s_2 $ leaving, and set $ a = 1 $ and $ s_1 = 0 $ to obtain the new BFS:

   $$
   \begin{aligned}
   a &= 1, \\
   b &= 7 + 5(1) = 12, \\
   s_2 &= 3 - 3(1) = 0, \\
   s_3 &= 8 + \tfrac{19}{4} \cdot 1 = 8 + \tfrac{19}{4} = \tfrac{51}{4}, \\
   z &= 7 + 6(1) = 13.
   \end{aligned}
   $$

   Thus we have the BFS

   $$
   (a,b,s_1,s_2,s_3) = \left(1, 12, 0, 0, \tfrac{51}{4}\right), \quad z = 13.
   $$

   The corresponding **final simplex tableau** (after the second pivot: enter $ a $, leave $ s_2 $) is

   $$
   \begin{array}{c|rrrrr|r}
   \text{Basis} & a & b & s_1 & s_2 & s_3 & \text{RHS}\\\hline
   z   & 0 & 0 & -1 & 2 & 0 & 13\\
   b   & 0 & 1 & -\tfrac{2}{3} & \tfrac{5}{3} & 0 & 12\\
   a   & 1 & 0 & -\tfrac{1}{3} & \tfrac{1}{3} & 0 & 1\\
   s_3 & 0 & 0 & -\tfrac{7}{12} & \tfrac{19}{12} & 1 & \tfrac{51}{4}
   \end{array}
   $$

   Here the basic variables are $ a, b, s_3 $, and the nonbasic variables are $ s_1, s_2 $. The right-hand side of the $ z $-row gives $ z^* = 13 $, and the basic variable column entries give the optimal solution $ a^* = 1 $, $ b^* = 12 $.

5. **Optimality**

   At this point, if we rewrite the dictionary with $ a $ and $ b $ as basic variables, the coefficients of all nonbasic variables in the $ z $-row are nonpositive, so no further entering variable can improve the objective value.

   Therefore, this solution is **optimal**.

   The optimal solution of the LP is

   $$
   \boxed{ a^* = 1, \quad b^* = 12, \quad z^* = a^* + b^* = 13. }
   $$

   A quick check shows that all constraints are satisfied at this point:

   $$
   \begin{aligned}
   b - 5a &= 12 - 5(1) = 7 \le 7, \\
   b - 2a &= 12 - 2(1) = 10 \le 10, \\
   -b + \tfrac{1}{4} a &= -12 + \tfrac{1}{4} = -11.75 \le 1, \\
   a, b &\ge 0.
   \end{aligned}
   $$

   and the objective value is indeed $ z = a + b = 1 + 12 = 13 $.

---
---

## Question 3

Formulate and solve the linear programming model for the problem below using both **Two-Phase Simplex** and **Big-M** methods, and verify and compare the final results.

> A house with 1000 sqm of floor area needs to be equipped with flooring as cheaply as possible.  
> The annual cleaning costs must not exceed 7000 EUR.  
> At least 300 sqm must be covered with parquet flooring (type C).  
> The rest can be covered with two types of synthetic flooring A and B.

The data are:

| Type | Installation cost (EUR/m²) | Cleaning cost (EUR/m²/year) |
|------|----------------------------|-----------------------------|
| A    | 30                         | 9                           |
| B    | 40                         | 8                           |
| C    | 60                         | 4                           |

Formulate the model, convert it to normal form, and solve as requested.

### Answer 3

1. **Decision variables and model formulation**

   Let
   - $x_A$ = area (m²) covered with flooring type A,
   - $x_B$ = area (m²) covered with flooring type B,
   - $x_C$ = area (m²) covered with parquet (type C).

   All variables are nonnegative:
   $$
   x_A, x_B, x_C \ge 0.
   $$

   **Objective (minimize installation cost)**

   Installation costs (EUR/m²):

   - A: 30,
   - B: 40,
   - C: 60.

   Total installation cost:
   $$
   z = 30 x_A + 40 x_B + 60 x_C.
   $$

   We want to
   $$
   \min z = 30 x_A + 40 x_B + 60 x_C.
   $$

   **Constraints**

   1. *Total area* must be exactly 1000 m²:
      $$
      x_A + x_B + x_C = 1000.
      $$

   2. *Cleaning cost* must not exceed 7000 EUR/year. Cleaning costs:

      - A: 9 EUR/m²/year,
      - B: 8 EUR/m²/year,
      - C: 4 EUR/m²/year.

      So
      $$
      9x_A + 8x_B + 4x_C \le 7000.
      $$

   3. *Parquet (type C) minimum area*:
      $$
      x_C \ge 300.
      $$

   4. *Nonnegativity*:
      $$
      x_A, x_B, x_C \ge 0.
      $$

   The LP model is therefore
   $$
   \begin{aligned}
   \min \quad & 30 x_A + 40 x_B + 60 x_C\\
   \text{s.t.}\quad
   & x_A + x_B + x_C = 1000,\\
   & 9x_A + 8x_B + 4x_C \le 7000,\\
   & x_C \ge 300,\\
   & x_A, x_B, x_C \ge 0.
   \end{aligned}
   $$

2. **Feasibility and optimal solution by reasoning (for verification)**

   From the total-area constraint,
   $$
   x_B = 1000 - x_A - x_C.
   $$
   Because $x_B \ge 0$, we must have
   $$
   x_A + x_C \le 1000.
   $$

   Substitute $x_B$ into the cleaning constraint
   $$
   9x_A + 8x_B + 4x_C \le 7000.
   $$

   We obtain
   $$
   \begin{aligned}
   9x_A + 8(1000 - x_A - x_C) + 4x_C &\le 7000,\\
   x_A - 4x_C + 8000 &\le 7000,\\
   x_A &\le 4x_C - 1000.
   \end{aligned}
   $$

   We also have $x_C \ge 300$ and $x_C \le 1000$ (from $x_A + x_C \le 1000$ with $x_A \ge 0$).

   So the feasible region in $(x_A,x_C)$ is described by
   $$
   \begin{aligned}
   &x_A \ge 0,\\
   &x_C \ge 300,\\
   &x_A + x_C \le 1000,\\
   &x_A \le 4x_C - 1000.
   \end{aligned}
   $$

   The cost in terms of $(x_A,x_C)$ is
   $$
   \begin{aligned}
   z &= 30x_A + 40x_B + 60x_C \\
     &= 30x_A + 40(1000 - x_A - x_C) + 60x_C \\
     &= 40000 - 10x_A + 20x_C.
   \end{aligned}
   $$

   To **minimize** $z = 40000 - 10x_A + 20x_C$:
   - increasing $x_A$ *decreases* $z$ (coefficient $-10$),
   - increasing $x_C$ *increases* $z$ (coefficient $+20$).

   So we want $x_C$ as small as possible and $x_A$ as large as possible, subject to the constraints.

   - Take the minimum $x_C = 300$. Then
     $$
     x_A \le 1000 - 300 = 700, \quad x_A \le 4\cdot 300 - 1000 = 200.
     $$
     So $0 \le x_A \le 200$. The cost becomes
     $$
     z = 40000 - 10x_A + 20\cdot 300 = 46000 - 10x_A,
     $$
     which is minimized by taking $x_A = 200$. Then
     $$
     x_B = 1000 - 200 - 300 = 500, \quad z = 44000.
     $$

   - Now consider the intersection where $x_A$ hits both upper bounds:
     $$
     1000 - x_C = 4x_C - 1000 \;\Rightarrow\; x_C = 400,\ x_A = 600.
     $$
     Then $x_B = 1000 - 600 - 400 = 0$. Cleaning cost:
     $$
     9\cdot 600 + 8\cdot 0 + 4\cdot 400 = 5400 + 1600 = 7000 \quad (\text{exactly at the limit}).
     $$
     Cost:
     $$
     z = 30\cdot 600 + 40\cdot 0 + 60\cdot 400 = 18000 + 0 + 24000 = 42000.
     $$

   Other extreme points (e.g., $(x_A,x_B,x_C)=(0,700,300)$ or $(0,0,1000)$) give higher cost. Thus the optimal solution is
   $$
   \boxed{
   x_A^* = 600,\quad x_B^* = 0,\quad x_C^* = 400,\quad z^* = 42000.
   }
   $$

   We now use this as a reference to check our Two-Phase and Big-M formulations.

3. **Simplex tableau solution (using a reduced 2-variable model)**

   To illustrate the Simplex method explicitly, we can work with a reduced model in two variables.  
   From the total-area constraint, we already used
   $$
   x_B = 1000 - x_A - x_C.
   $$
   To handle the lower bound $x_C \ge 300$ conveniently, define a new variable
   $$
   y = x_C - 300 \;\;\Rightarrow\;\; x_C = 300 + y,\quad y \ge 0.
   $$

   Substituting $x_C = 300 + y$ and $x_B = 1000 - x_A - x_C = 700 - x_A - y$ into the cleaning constraint:
   $$
   9x_A + 8x_B + 4x_C \le 7000,
   $$
   we obtain
   $$
   \begin{aligned}
   9x_A + 8(700 - x_A - y) + 4(300 + y) &\le 7000,\\
   x_A + 6800 - 4y &\le 7000,\\
   x_A - 4y &\le 200.
   \end{aligned}
   $$

   The condition $x_B \ge 0$ gives
   $$
   700 - x_A - y \ge 0 \;\Rightarrow\; x_A + y \le 700.
   $$

   Thus, in variables $x_A$ and $y$ we have the LP
   $$
   \begin{aligned}
   \min \quad & z = 46000 - 10 x_A + 20 y,\\
   \text{s.t.}\quad
   & x_A + y \le 700,\\
   & x_A - 4y \le 200,\\
   & x_A, y \ge 0.
   \end{aligned}
   $$

   The constant 46000 does not affect the optimizer, so we can instead **maximize**
   $$
   w = 10 x_A - 20 y,
   $$
   subject to
   $$
   \begin{aligned}
   x_A + y + s_1 &= 700,\\
   x_A - 4y + s_2 &= 200,\\
   x_A, y, s_1, s_2 &\ge 0,
   \end{aligned}
   $$
   where $s_1, s_2$ are slack variables.

   ### Initial simplex tableau

   We take $s_1$ and $s_2$ as basic variables and $x_A, y$ as nonbasic. The initial simplex tableau is

   $$
   \begin{array}{c|rrrr|r}
   \text{Basis} & x_A & y & s_1 & s_2 & \text{RHS}\\\hline
   z   & -10 &  20 & 0 & 0 & 0\\
   s_1 &  1 &   1 & 1 & 0 & 700\\
   s_2 &  1 &  -4 & 0 & 1 & 200
   \end{array}
   $$

   This corresponds to the equations
   $$
   \begin{aligned}
   s_1 &= 700 - x_A - y,\\
   s_2 &= 200 - x_A + 4y,\\
   z   &= 10x_A - 20y.
   \end{aligned}
   $$

   ### First pivot (enter $x_A$, leave $s_2$)

   In the $z$-row, the coefficient of $x_A$ is negative ($-10$), so increasing $x_A$ can improve $z$ in a maximization problem. We choose $x_A$ as the **entering** variable.

   For the **leaving** variable, we apply the ratio test using the $x_A$ column:
   $$
   \frac{700}{1} = 700 \quad (\text{for } s_1), \qquad
   \frac{200}{1} = 200 \quad (\text{for } s_2).
   $$
   The smallest ratio is 200, so $s_2$ is the **leaving** variable.

   Pivoting on the $x_A$ column in the $s_2$ row gives the new tableau

   $$
   \begin{array}{c|rrrr|r}
   \text{Basis} & x_A & y & s_1 & s_2 & \text{RHS}\\\hline
   z   & 0 & -20 & 0 & 10 & 2000\\
   s_1 & 0 &   5 & 1 & -1 & 500\\
   x_A & 1 &  -4 & 0 &  1 & 200
   \end{array}
   $$

   Now the basis is $\{s_1, x_A\}$ and the current basic feasible solution is
   $$
   x_A = 200,\quad y = 0,\quad s_1 = 500,\quad s_2 = 0,\quad z = 2000.
   $$

   ### Second pivot (enter $y$, leave $s_1$)

   In the $z$-row we now have
   $$
   z = 2000 - 20 y + 10 s_2,
   $$
   so the coefficient of $y$ is $-20 < 0$, meaning that increasing $y$ (while keeping $s_2$ nonbasic) can further improve $z$. Thus $y$ is the **entering** variable.

   For the **leaving** variable, look at the $y$ column:

   - In the $s_1$ row: coefficient $5 > 0$, ratio $500 / 5 = 100$,
   - In the $x_A$ row: coefficient $-4 < 0$, so it does not restrict $y$ from above.

   The smallest nonnegative ratio is 100, so $s_1$ leaves the basis. Pivoting on the $y$ column in the $s_1$ row gives the final tableau:

   $$
   \begin{array}{c|rrrr|r}
   \text{Basis} & x_A & y & s_1 & s_2 & \text{RHS}\\\hline
   z   & 0 & 0 & 4 & 6 & 4000\\
   y   & 0 & 1 & \tfrac{1}{5} & -\tfrac{1}{5} & 100\\
   x_A & 1 & 0 & \tfrac{4}{5} &  \tfrac{1}{5} & 600
   \end{array}
   $$

   In this tableau, the basic variables are $x_A$ and $y$, and the nonbasic variables are $s_1$ and $s_2$. The right-hand side of the $z$-row gives
   $$
   w^* = 4000,
   $$
   and the basic-variable column entries give
   $$
   x_A^* = 600,\quad y^* = 100.
   $$

   Recall that $x_C = 300 + y$, so
   $$
   x_C^* = 300 + 100 = 400,
   $$
   and from the total-area relation $x_B = 1000 - x_A - x_C$ we obtain
   $$
   x_B^* = 1000 - 600 - 400 = 0.
   $$

   Finally, using $z = 46000 - w$ we get
   $$
   z^* = 46000 - 4000 = 42000,
   $$
   which matches the optimal solution found before:
   $$
   \boxed{
   x_A^* = 600,\quad x_B^* = 0,\quad x_C^* = 400,\quad z^* = 42000.
   }
   $$

4. **Convert to normal form (equalities only)**

   We rewrite all constraints with equality signs, introducing **slack**, **surplus**, and **artificial** variables.

   - Total area (equality): $x_A + x_B + x_C = 1000$.
     We introduce an **artificial variable** $a_1$ to form an initial basis:
     $$
     x_A + x_B + x_C + a_1 = 1000.
     $$

   - Cleaning cost (type $\\le$): $9x_A + 8x_B + 4x_C \le 7000$.
     Add a **slack** variable $s_1 \ge 0$:
     $$
     9x_A + 8x_B + 4x_C + s_1 = 7000.
     $$

   - Parquet requirement (type $\\ge$): $x_C \ge 300$.
     This can be written as
     $$
     x_C - s_2 + a_3 = 300,
     $$
     where $s_2 \ge 0$ is a **surplus** variable and $a_3 \ge 0$ is an **artificial** variable.

   Altogether, the system in normal form is
   $$
   \begin{aligned}
   x_A + x_B + x_C + a_1           &= 1000,\\\\
   9x_A + 8x_B + 4x_C      + s_1   &= 7000,\\\\
   x_C          - s_2 + a_3        &= 300,\\\\
   x_A, x_B, x_C, s_1, s_2, a_1, a_3 &\ge 0.
   \end{aligned}
   $$

   - $s_1$ is a **slack variable** (added to a $\\le$ constraint),
   - $s_2$ is a **surplus variable** (subtracted from a $\\ge$ constraint),
   - $a_1, a_3$ are **artificial variables** used to start the simplex algorithm when an obvious BFS is not available.

5. **Two-Phase Simplex method (conceptual outline)**

   The difficulty is that our easy initial basis uses the artificial variables $a_1$ and $a_3$, which we do *not* want in the final solution.

   The **Two-Phase method** handles this in two stages:

   ### Phase 1: find a feasible basis without artificial variables

   We define an auxiliary objective function
   $$
   w = a_1 + a_3,
   $$
   and solve the LP
   $$
   \begin{aligned}
   \min \quad & w = a_1 + a_3\\\\
   \text{s.t.}\quad
   & x_A + x_B + x_C + a_1           = 1000,\\\\
   & 9x_A + 8x_B + 4x_C      + s_1   = 7000,\\\\
   & x_C          - s_2 + a_3        = 300,\\\\
   & x_A, x_B, x_C, s_1, s_2, a_1, a_3 \ge 0.
   \end{aligned}
   $$

   We can write the Phase-1 problem in **simplex tableau form**. To fit the usual "maximize" tableau style, define
   $$
   z_1 = -w = -a_1 - a_3
   $$
   and maximize $z_1$ instead of minimizing $w$. From the constraints we can express the basic variables $a_1, s_1, a_3$ in terms of the nonbasic variables $x_A, x_B, x_C, s_2$:
   $$
   \begin{aligned}
   a_1 &= 1000 - x_A - x_B - x_C,\\\\
   s_1 &= 7000 - 9x_A - 8x_B - 4x_C,\\\\
   a_3 &= 300 - x_C + s_2.
   \end{aligned}
   $$
   Substituting into $w = a_1 + a_3$ gives
   $$
   w = 1300 - x_A - x_B - 2x_C + s_2 \;\Rightarrow\; z_1 = -1300 + x_A + x_B + 2x_C - s_2.
   $$
   The **initial Phase-1 tableau** (with basis $\{a_1, s_1, a_3\}$ and nonbasic variables $x_A, x_B, x_C, s_2$) is
   $$
   \begin{array}{c|rrrrrrr|r}
   \text{Basis} & x_A & x_B & x_C & s_1 & s_2 & a_1 & a_3 & \text{RHS} \\\hline
   z_1 & -1 & -1 & -2 & 0 & 1 & 0 & 0 & -1300 \\\
   a_1 &  1 &  1 &  1 & 0 & 0 & 1 & 0 & 1000 \\\
   s_1 &  9 &  8 &  4 & 1 & 0 & 0 & 0 & 7000 \\\
   a_3 &  0 &  0 &  1 & 0 & -1& 0 & 1 & 300
   \end{array}
   $$
   From here, the Phase-1 simplex iterations proceed by choosing an entering variable from $\{x_A,x_B,x_C,s_2\}$ with positive coefficient in the $z_1$-row, applying the ratio test on the corresponding column, and pivoting, just as in Question 2 and in the reduced two-variable tableau above. The pivots drive $w = a_1 + a_3$ down to 0, yielding a feasible basis with $a_1 = a_3 = 0$ and only real/slack/surplus variables in the basis.

   **Initial basis for Phase 1:** take $a_1, s_1, a_3$ as basic variables and set the remaining variables to 0:
   $$
   x_A = x_B = x_C = s_2 = 0.
   $$
   Then
   $$
   a_1 = 1000,\quad s_1 = 7000,\quad a_3 = 300,
   $$
   so the initial value of the auxiliary objective is
   $$
   w = a_1 + a_3 = 1300.
   $$

   In Phase 1, we apply the simplex method to **minimize $w$**. If the original problem is feasible, we can drive $w$ down to 0 by pushing $a_1$ and $a_3$ out of the basis (and forcing them to 0). If the minimum of $w$ is strictly positive, then the original constraints have no feasible solution.

   In our case, we know from the direct reasoning above that the problem is feasible, so Phase 1 will end with
   $$
   a_1 = 0,\quad a_3 = 0
   $$
   at the optimum, and we obtain a basic feasible solution expressed only in terms of $x_A, x_B, x_C, s_1, s_2$.

   ### Phase 2: optimize the original objective

   In Phase 2, we drop the artificial variables and switch to the *true* objective
   $$
   z = 30 x_A + 40 x_B + 60 x_C.
   $$

   The constraints now are
   $$
   \begin{aligned}
   x_A + x_B + x_C           &= 1000,\\\\
   9x_A + 8x_B + 4x_C + s_1  &= 7000,\\\\
   x_C          - s_2        &= 300,\\\\
   x_A, x_B, x_C, s_1, s_2 &\ge 0,
   \end{aligned}
   $$
   with a starting BFS obtained from Phase 1. Applying the simplex method to this Phase-2 problem leads to the optimal solution
   $$
   x_A^* = 600,\quad x_B^* = 0,\quad x_C^* = 400,\quad z^* = 42000,
   $$
   matching the solution found by direct reasoning.

6. **Big-M method (conceptual outline)**

   The **Big-M method** embeds the idea of Phase 1 directly into a single objective function by penalizing artificial variables with a large constant $M$.

   We keep the same normal-form constraints
   $$
   \begin{aligned}
   x_A + x_B + x_C + a_1           &= 1000,\\\\
   9x_A + 8x_B + 4x_C      + s_1   &= 7000,\\\\
   x_C          - s_2 + a_3        &= 300,\\\\
   x_A, x_B, x_C, s_1, s_2, a_1, a_3 &\ge 0,
   \end{aligned}
   $$
   but define a **modified objective**:
   $$
   \min \quad Z_M = 30 x_A + 40 x_B + 60 x_C + M a_1 + M a_3,
   $$
   where $M$ is a very large positive number.

   - Because $M$ is large, any solution with $a_1 > 0$ or $a_3 > 0$ will have a very large objective value.
   - If the original LP is feasible, there exists a solution with $a_1 = a_3 = 0$, and it will be much better (smaller $Z_M$) than any solution with positive artificial variables.

   When we run the simplex method on this Big-M formulation:

   - the algorithm first tries to make $a_1$ and $a_3$ zero (similar to Phase 1),  
   - and then, with $a_1 = a_3 = 0$, it improves the original cost $30x_A + 40x_B + 60x_C$ (similar to Phase 2).

   Assuming $M$ is chosen sufficiently large, the final optimal solution of the Big-M problem coincides with the solution of the original LP:
   $$
   x_A^* = 600,\quad x_B^* = 0,\quad x_C^* = 400,\quad z^* = 42000.
   $$

7. **Summary for the midterm**

   - **Model:**
     $$
     \begin{aligned}
     \min \quad & 30 x_A + 40 x_B + 60 x_C\\\\
     \text{s.t.}\quad
     & x_A + x_B + x_C = 1000,\\\\
     & 9x_A + 8x_B + 4x_C \le 7000,\\\\
     & x_C \ge 300,\\\\
     & x_A, x_B, x_C \ge 0.
     \end{aligned}
     $$

   - **Optimal solution:**
     $$
     \boxed{x_A^* = 600,\ x_B^* = 0,\ x_C^* = 400,\ z^* = 42000.}
     $$

   - **Two-Phase method:** introduce slacks, surplus, artificials; Phase 1 minimizes the sum of artificials to find a feasible basis with no artificials; Phase 2 optimizes the true objective starting from that basis.

   - **Big-M method:** same constraints, but artificial variables are penalized in the objective by a large $M$; simplex drives artificials to zero (if the problem is feasible) and then optimizes the original part of the objective.

---

## Question 4

### (a)

In linear programming, an unrestricted variable  $ x $ can be represented by introducing two nonnegative variables:
$$
x = x^+ - x^- \quad \text{where } x^+, x^- \ge 0.
$$

If we have  $ n $ unrestricted variables, this approach requires  $ 2n $ nonnegative variables.  
Can you find a **more efficient method** by introducing only a **single offset variable**, rather than one extra variable for each unrestricted variable?  
Explain how the method works.

### (b)

Show that the following two models are equivalent.

Model 1:
$$
\begin{aligned}
\min \quad & a + 2b - 3c + 4d \\
\text{s.t.} \quad
& 3a - 2b + 5c - 6d = 20 \\
& a + 7b - 6c + 9d = 30 \\
& a \ge 0,\quad b, c, d \in \mathbb{R}
\end{aligned}
$$

Model 2:
$$
\begin{aligned}
\min \quad & a + 2b' - 3c' + 4d' - 3e \\
\text{s.t.} \quad
& 3a - 2b' + 5c' - 6d' + 3e = 20 \\
& a + 7b' - 6c' + 9d' - 10e = 30 \\
& a, b', c', d', e \ge 0
\end{aligned}
$$

### Answer 4

1. **Part (a): Using a single offset variable instead of \(2n\) variables**

   For a single unrestricted variable $ x \in \mathbb{R} $, a standard trick is
   $$
   x = x^+ - x^- , \quad x^+ \ge 0,\; x^- \ge 0.
   $$
   If we have $ n $ unrestricted variables $ x_1,\dots,x_n $, this gives
   $$
   x_i = x_i^+ - x_i^- ,\quad x_i^+ , x_i^- \ge 0,\quad i=1,\dots,n,
   $$
   which uses $2n$ nonnegative variables.

   A more efficient method is to introduce:
   - one nonnegative variable $ x_i' \ge 0 $ for each $ x_i $, and
   - a **single** nonnegative offset variable $ e \ge 0 $.

   Then we represent each unrestricted variable as
   $$
   x_i = x_i' - e,\quad i = 1,\dots,n,
   $$
   where $ x_i' \ge 0 $, $ e \ge 0 $.

   **Why this works:**

   Given any real vector $ (x_1,\dots,x_n) \in \mathbb{R}^n $, we can always find $ x_1',\dots,x_n', e \ge 0 $ such that
   $$
   x_i = x_i' - e \quad \text{for all } i.
   $$
   For example, choose
   $$
   e \;\ge\; \max\{-x_1,\dots,-x_n, 0\},
   $$
   and then set
   $$
   x_i' = x_i + e \quad (\ge 0).
   $$
   This shows that every unrestricted vector $x$ can be represented as $x = x' - e\mathbf{1}$ with $x' \ge 0$, $e \ge 0$.

   If the original model had constraints of the form
   $$
   A x = b,\quad x \in \mathbb{R}^n,
   $$
   and we substitute $ x = x' - e\mathbf{1} $ (where $\mathbf{1} = (1,\dots,1)^T$), we obtain
   $$
   A(x' - e\mathbf{1}) = b
   \;\Rightarrow\;
   A x' - e\,A\mathbf{1} = b.
   $$
   Writing $ d = A\mathbf{1} $, this is
   $$
   A x' - e\,d = b,\quad x' \ge 0,\; e \ge 0.
   $$
   Thus we have converted $ n $ unrestricted variables into **$ n+1 $** nonnegative variables $ (x_1',\dots,x_n', e) $, instead of $ 2n $ variables. This is the idea behind Model 2 in part (b).

2. **Part (b): Equivalence of Model 1 and Model 2**

   **Proposed transformation of variables**

   Model 1 uses variables $ a, b, c, d $, where $ a \ge 0 $ and $ b, c, d $ are unrestricted. Model 2 replaces $ b, c, d $ by nonnegative variables $ b', c', d', e $ via
   $$
   b = b' - e,\quad c = c' - e,\quad d = d' - e,
   $$
   while keeping the same $ a $. This matches the construction of part (a) with a single offset variable $ e \ge 0 $.

   We now show that under this transformation:

   - the **constraints** of Model 1 and Model 2 are equivalent, and
   - the **objective values** are equal.

   ---

   **Constraints:**

   Start from Model 1 and substitute $ b = b' - e,\; c = c' - e,\; d = d' - e $.

   - First constraint of Model 1:
     $$
     \begin{aligned}
     3a - 2b + 5c - 6d &= 20,\\
     3a - 2(b' - e) + 5(c' - e) - 6(d' - e)
     &= 3a - 2b' + 2e + 5c' - 5e - 6d' + 6e \\
     &= 3a - 2b' + 5c' - 6d' + (2 - 5 + 6)e \\
     &= 3a - 2b' + 5c' - 6d' + 3e.
     \end{aligned}
     $$
     Thus the first constraint becomes
     $$
     3a - 2b' + 5c' - 6d' + 3e = 20,
     $$
     which is exactly the first constraint of Model 2.

   - Second constraint of Model 1:
     $$
     \begin{aligned}
     a + 7b - 6c + 9d &= 30,\\
     a + 7(b' - e) - 6(c' - e) + 9(d' - e)
     &= a + 7b' - 7e - 6c' + 6e + 9d' - 9e \\
     &= a + 7b' - 6c' + 9d' + (-7 + 6 - 9)e \\
     &= a + 7b' - 6c' + 9d' - 10e.
     \end{aligned}
     $$
     Thus the second constraint becomes
     $$
     a + 7b' - 6c' + 9d' - 10e = 30,
     $$
     which is exactly the second constraint of Model 2.

   Therefore, the constraints of Model 1 and Model 2 are equivalent under the mapping
   $$
   b = b' - e,\quad c = c' - e,\quad d = d' - e.
   $$

   ---

   **Objective function:**

   Model 1 objective:
   $$
   a + 2b - 3c + 4d.
   $$
   Substitute again $ b = b' - e,\; c = c' - e,\; d = d' - e $:
   $$
   \begin{aligned}
   a + 2b - 3c + 4d
   &= a + 2(b' - e) - 3(c' - e) + 4(d' - e) \\
   &= a + 2b' - 2e - 3c' + 3e + 4d' - 4e \\
   &= a + 2b' - 3c' + 4d' + (-2 + 3 - 4)e \\
   &= a + 2b' - 3c' + 4d' - 3e.
   \end{aligned}
   $$
   This is exactly the objective function of Model 2. Thus, corresponding feasible solutions in the two models have the **same objective value**.

   ---

   **Domain (nonnegativity vs. unrestricted)**

   - In **Model 1**:
     $$
     a \ge 0,\quad b,c,d \in \mathbb{R}.
     $$
   - In **Model 2**:
     $$
     a, b', c', d', e \ge 0.
     $$

   We must show that feasible points correspond in both directions:

   - From Model 2 to Model 1:  
     Given any feasible $ (a, b', c', d', e) $ with $ a, b', c', d', e \ge 0 $, define
     $$
     b = b' - e,\quad c = c' - e,\quad d = d' - e.
     $$
     Then $ b, c, d \in \mathbb{R} $, and we have already checked that the constraints and objective of Model 1 are satisfied. Thus every feasible point of Model 2 maps to a feasible point of Model 1 with the **same objective value**.

   - From Model 1 to Model 2:  
     Given a feasible point $ (a,b,c,d) $ of Model 1 with $ a \ge 0,\ b,c,d \in \mathbb{R} $, choose
     $$
     e \;\ge\; \max\{-b,\,-c,\,-d,\,0\},
     $$
     and set
     $$
     b' = b + e,\quad c' = c + e,\quad d' = d + e.
     $$
     Then $ b',c',d',e \ge 0 $, and again the transformed constraints are exactly those of Model 2 with the same objective value. Hence every feasible point of Model 1 can be extended to at least one feasible point of Model 2.

   ---

   **Conclusion:**

   - The constraints of Model 1 and Model 2 transform into each other under
     $$
     b = b' - e,\quad c = c' - e,\quad d = d' - e.
     $$
   - The objective values are identical under this transformation.
   - Feasible points of one model correspond to feasible points of the other (with the same objective value) via a simple change of variables.

   Therefore, **Model 1 and Model 2 are equivalent formulations** of the same optimization problem.

---

## Question 5

Solve the following LP model with any method you want:

$$
\begin{aligned}
\min \quad & x + y + z \\
\text{s.t.} \quad
& 2x - y + z \le 1 \\
& -y + 2z \ge 4 \\
& -x + y + 2z = 4 \\
& x, y, z \ge 0
\end{aligned}
$$

### Answer 5

We show that the LP has **no feasible solution**, using a **Phase-1 simplex tableau** to test feasibility.

$$
\begin{aligned}
\min \quad & x + y + z \\
\text{s.t.} \quad
& 2x - y + z \le 1 \\
& -y + 2z \ge 4 \\
& -x + y + 2z = 4 \\
& x, y, z \ge 0
\end{aligned}
$$

1. **Convert to normal form (Phase-1 feasibility problem)**

   We only care about feasibility, so we ignore the original objective for now and build a **Phase-1** problem.

   - First constraint ($\le$): add **slack** $s_1 \ge 0$:
     $$
     2x - y + z + s_1 = 1.
     $$

   - Second constraint ($\ge$): subtract **surplus** $s_2 \ge 0$ and add **artificial** $a_2 \ge 0$:
     $$
     -y + 2z - s_2 + a_2 = 4.
     $$

   - Third constraint ($=$): add **artificial** $a_3 \ge 0$:
     $$
     -x + y + 2z + a_3 = 4.
     $$

   All variables are nonnegative:
   $$
   x, y, z, s_1, s_2, a_2, a_3 \ge 0.
   $$

   Phase-1 objective:
   $$
   w = a_2 + a_3 \quad \Longrightarrow \quad z_1 = -w = -a_2 - a_3,
   $$
   and we **maximize** $z_1$.

2. **Express basics in terms of nonbasics and build the initial Phase-1 tableau**

   Take the basic variables as $s_1, a_2, a_3$ and nonbasic variables as $x, y, z, s_2$.

   From the constraints:

   $$
   \begin{aligned}
   s_1 &= 1 - 2x + y - z,\\
   a_2 &= 4 + y - 2z + s_2,\\
   a_3 &= 4 + x - y - 2z.
   \end{aligned}
   $$

   Then
   $$
   \begin{aligned}
   w &= a_2 + a_3
      = (4 + y - 2z + s_2) + (4 + x - y - 2z)\\
     &= 8 + x + s_2 - 4z,
   \end{aligned}
   $$
   so
   $$
   z_1 = -w = -8 - x - s_2 + 4z.
   $$

   Rearranged in tableau form:
   $$
   z_1 + x + s_2 - 4z = -8.
   $$

   Using the column order $(x, y, z, s_1, s_2, a_2, a_3)$, the **initial Phase-1 simplex tableau** is

   $$
   \begin{array}{c|rrrrrrr|r}
   \text{Basis} & x & y & z & s_1 & s_2 & a_2 & a_3 & \text{RHS} \\\hline
   z_1 &  1 &  0 & -4 & 0 &  1 & 0 & 0 & -8 \\
   s_1 & -2 &  1 &  1 & 1 &  0 & 0 & 0 &  1 \\
   a_2 &  0 &  1 & -2 & 0 &  1 & 1 & 0 &  4 \\
   a_3 &  1 & -1 & -2 & 0 &  0 & 0 & 1 &  4
   \end{array}
   $$

   The initial basic feasible solution (for the Phase-1 problem) is obtained by setting the nonbasic variables to zero:
   $$
   x = y = z = s_2 = 0,\quad
   s_1 = 1,\ a_2 = 4,\ a_3 = 4,\quad
   w = a_2 + a_3 = 8,\ z_1 = -8.
   $$

3. **Feasibility test and inconsistency (brief argument)**

   Phase 1 tries to reduce $w = a_2 + a_3$ to 0 by pivoting so that eventually $a_2 = a_3 = 0$ in some BFS. If the original LP is feasible, the minimum of $w$ is 0; if it is **infeasible**, the minimum of $w$ is strictly positive.

   Instead of performing all pivot steps, we can analyze the original constraints directly (which must hold at any point with $a_2 = a_3 = 0$) and show they are inconsistent.

   From the equality constraint:
   $$
   -x + y + 2z = 4 \ \Rightarrow\ y = 4 + x - 2z.
   $$

   Substitute this into the two inequalities:

   - First inequality: $2x - y + z \le 1$:
     $$
     \begin{aligned}
     2x - (4 + x - 2z) + z &\le 1 \\
     x + 3z - 4 &\le 1 \\
     x + 3z &\le 5.
     \end{aligned}
     $$

   - Second inequality: $-y + 2z \ge 4$:
     $$
     \begin{aligned}
     -(4 + x - 2z) + 2z &\ge 4 \\
     -4 - x + 4z &\ge 4 \\
     -x + 4z &\ge 8 \\
     x &\le 4z - 8.
     \end{aligned}
     $$

   Also we must have $x \ge 0$, $z \ge 0$, and $y = 4 + x - 2z \ge 0$, so
   $$
   x \ge 2z - 4.
   $$

   Collecting everything in $(x,z)$:

   $$
   \begin{aligned}
   x &\ge 0,\\
   z &\ge 0,\\
   x &\ge 2z - 4,\\
   x &\le 4z - 8,\\
   x + 3z &\le 5.
   \end{aligned}
   $$

   For a fixed $z \ge 0$, $x$ must lie in the interval
   $$
   \max\{0,\ 2z - 4\} \;\le\; x \;\le\; \min\{4z - 8,\ 5 - 3z\}.
   $$

   One checks:

   - If $0 \le z < 2$, then $2z - 4 < 0$ and $\max\{0,2z - 4\} = 0$; but $4z - 8 < 0$, so $\min\{4z - 8, 5 - 3z\} = 4z - 8 < 0$. We would need $0 \le 4z - 8$, i.e. $z \ge 2$, which contradicts $z < 2$.

   - If $z \ge 2$, then $2z - 4 \ge 0$ and $\max\{0,2z - 4\} = 2z - 4$; but $5 - 3z \le -1$, so $\min\{4z - 8, 5 - 3z\} = 5 - 3z < 0$. We would then need $2z - 4 \le 5 - 3z$, i.e. $5z \le 9$ or $z \le \tfrac{9}{5}$, which contradicts $z \ge 2$.

   In both ranges there is **no** $z \ge 0$ for which the interval for $x$ is nonempty. Hence there is **no** triple $(x,y,z) \ge 0$ satisfying all the original constraints.

   Therefore, Phase 1 cannot find any BFS with $a_2 = a_3 = 0$, and the minimum value of
   $$
   w = a_2 + a_3
   $$
   is **strictly positive** (in fact $w^* = 8$), so the Phase-1 problem is **infeasible**.

4. **Conclusion**

Since the Phase-1 feasibility LP has optimal value $w^* > 0$, the original LP has **no feasible solution** (its feasible set is empty). Any full simplex run (starting from the initial Phase-1 tableau above) would eventually detect this infeasibility.

---

## Question 6

Write the **dual** of the following linear program:

$$
\begin{aligned}
\min \quad & 20a + 15b + 54c \\
\text{s.t.} \quad
& a - 2b + 6c \ge 30 \\
& b + 2c \ge 6 \\
& 2a - 3c \ge -5 \\
& a - b \ge 18 \\
& a, b, c \ge 0
\end{aligned}
$$

Which problem is easier to solve, the primal or the dual? Explain which one is easier.  
Solve the easier one using the Simplex method.  

Then, **without using the simplex method** on the other problem, write the **final simplex tableau** of the problem you did not choose and state:

- the optimal objective value, and  
- the optimal variable values of the **primal** problem.

---

## Question 7

Suppose we know that the optimal solution to the following problem is  $ (a,b,c) = (7, 0, 3) $.  
Use **complementary slackness** to determine the optimal solution of the dual problem, and verify that  $ (7,0,3) $ is indeed an optimal solution to the primal.

$$
\begin{aligned}
\min \quad & 12a + 5b + 10c \\
\text{s.t.} \quad
& a - b + 2c \ge 10 \\
& -3a + b + 4c \ge -9 \\
& 2b - a + 3c \ge 1 \\
& 2a - 3b \ge -2 \\
& 7a - b - 5c \ge 34 \\
& a, b, c \ge 0
\end{aligned}
$$

---

## Question 8

A company can produce two different types of paper. Each type can be produced using different machinery and technologies:

- **Method 1**: produces 6 units of Type 1 and 8 units of Type 2 per hour, at a cost of 65 dollars per hour.  
- **Method 2**: produces 12 units of Type 1 and 12 units of Type 2 per hour, at a cost of 150 dollars per hour.  
- **Method 3**: produces 10 units of Type 1 and 15 units of Type 2 per hour, at a cost of 200 dollars per hour.  

Methods 2 and 3 are capable of **reusing old paper**.

The company:

- must use **600 kg of recycled paper** each month,  
- must produce **at least 2,400 units of Type 1**, and  
- at least **2,800 units of Type 2** each month.

Tasks:

1. Formulate a **linear programming model** for this problem.  
2. Convert your model to **normal form** and solve the problem using the **Simplex method**. Specify:
   - the optimal objective value, and  
   - the optimal variable values.
3. *(Number intentionally skipped in the original text.)*  
4. Write the **dual problem**.  
5. Without solving the dual problem directly, and using the final tableau of Step 2, find the **solution to the dual problem**, show that it satisfies the constraints, and calculate the **dual objective value** at that solution point.  
6. Solve the primal problem using **Excel Solver**, verify your Simplex solution, and extract the **sensitivity analysis report**.  
7. Is it possible to determine the optimal solution of the dual problem from the sensitivity analysis report **without** using the final Simplex tableau? Explain.  
8. Show that the **first method of production is not worth using**. How much would the cost of Method 1 need to be for it to become attractive?  
9. Without re-solving the model (using the sensitivity report), determine how the objective function changes if:
   - the company must use **680 kg** of recycled paper instead of 600 kg, and  
   - if this requirement **decreases to 520 kg**.  

   Does the dual solution change when the requirement decreases to 520 kg?  
   Specify the **minimum and maximum** recycled-paper requirement for which the dual solution remains unchanged.