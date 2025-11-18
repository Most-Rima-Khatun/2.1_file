module excess_3to_bcd(a,b,c,d,w,x,y,z);
output a,b,c,d;
input w,x,y,z;

wire p,q,r;
and(p,y,z);
not(q,p);
or(r,x,p);


not(d,z);
xor(c,y,z);
xor(b,x,q);
and(a,w,r);
endmodule

