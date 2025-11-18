module fadd(s,c,a,b,cin);
output s,c;
input a,b,cin;
wire s0,s1,s2;

xor(s0,a,b);
xor(s,s0,cin);

and(s2,a,b);
and(s1,s0,cin);

or(c,s1,s2);
endmodule
