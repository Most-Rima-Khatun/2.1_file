module jk_ff(q,qb,j,k,clr,clk);

output q,qb;
input j,k,clk,clr;
wire a,b,c,d,e,f,cb;


nand(a,j,clr,clk,qb);
nand(b,k,clk,q);
nand(c,a,d);
nand(d,b,clr,c);
not(cb,clk);
nand(e,c,cb);
nand(f,d,cb);


nand(q,e,qb);
nand(qb,f,q,clr);

endmodule
module syn(q,qbar,clk,clr);
input clk,clr;
output[3:0]q,qbar;






or(k2,q[3],q[0]);
and(p,q[3],q[1]);
or(j1,qbar[2],p);
xnor(k1,q[3],q[0]);
xnor(j0,q[3],q[1]);
and(a,qbar[3],qbar[2]);
and(b,qbar[2],qbar[1]);
or(k0,a,b);

jk_ff f3(q[3],qbar[3],q[2],qbar[0],clr,clk);
jk_ff f2(q[2],qbar[2],1,k2,clr,clk);
jk_ff f1(q[1],qbar[1],j1,k1,clr,clk);
jk_ff f0(q[0],qbar[0],j0,k0,clr,clk);

endmodule
