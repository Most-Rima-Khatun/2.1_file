module syn_counter(q,qbar,clk,clr);
output [3:0]q,qbar;
input clk,clr;

wire c1,c2,c3,c4,c5;
wire w0,w1,w2,w3,c20;
wire x0,x1,x2;
wire j0,k0,j1,k1,j2,k2,j3,k3;

and(c1,q[3],q[2],q[1]);
and(c2,qbar[3],qbar[2],qbar[1]);
or(j0,c1,c2);
and(c3,qbar[3],qbar[2];
and(c4,qbar[2],qbar[1]);
and(c5,qbar[3],qbar[1])
or(k0,c1,c3,c4,c5);

ms_ff a1(q[0],qbar[0],j0,k0,clk,clr);

and(w0,q[3],qbar[2],q[0]);
and(c20,qbar[3],qbar[2],qbar[0]);
or(j1,w0,c20);
and(w1,q[3],qbar[2]);
and(w2,q[3],q[0]);
and(w3,qbar[3],qbar[0]);
or(k1,w1,w2,w3);

ms_ff a2(q[1],qbar[1],j1,k1,clk,clr);

and(x0,q[1],q[0]);
and(x1,q[2],q[0]);
and(x2,qbar[3],qbar[1],qbar[0]);
or(j2,x0,x1,x2);
or(k2,q[3],qbar[1],q[0]);

ms_ff a3(q[2],qbar[2],j2,k2,clk,clr);

and(j3,q[2],q[1]);
or(k3,j3,qbar[0]);

ms_ff a4(q[3],qbar[3],j3,k3,clk,clr);
endmodule
module ms_ff(q,qbar,j,k,clk,clr);
output q,qbar;
input j,k,clk,clr;
wire a,b,c,d,y,ybar,cbar;

nand(a,j,clk,clr,qbar);
nand(b,clk,q,k);
nand(y,ybar,a);
nand(ybar,y,b,clr);

not(cbar,clk);

nand(c,y,cbar);
nand(d,cbar,ybar);
nand(q,qbar,c);
nand(qbar,q,clr,d);
endmodule
