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

### Answer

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

    -  $ (0,0) $
    -  $ (2.5, 0) $
    -  $ (2.5, 2.25) $
    -  $ \left(\frac{4}{5}, \frac{24}{5}\right) $
    -  $ (0, 5) $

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

4. **Geometric meaning of degeneracy (midterm intuition)**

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