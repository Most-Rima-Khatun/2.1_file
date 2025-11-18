module bcd_to_excess_3(w,x,y,z,a,b,c,d);
output w,x,y,z;
input a,b,c,d;

wire p,q;

or(p,c,d);
and(q,b,p);

not(z,d);
xnor(y,c,d);
xor(x,b,p);
or(w,a,q);

endmodule

