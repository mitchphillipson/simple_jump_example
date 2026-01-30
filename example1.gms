$title Example 1

variable x;
variable y;
variable obj_val;

equation obj;
equation constr1;
equation constr2;

obj.. obj_val =e= 3*x + 5*y;

constr1.. 2*x + 3*y =l= 12;
constr2.. -x + y =l= 3;

x.lo = 0;
y.lo = 0;


model example1 /all/;

Option LP = IPOPT;

solve example1 using lp maximizing obj_val;
