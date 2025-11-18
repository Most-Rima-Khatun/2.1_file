/*module jk_FF(q,qbar,j,k,clk,clr);
output q,qbar;
input j,k,clk,clr;
wire a,b,c,d,y,ybar,cbar;

nand(a,j,clk,clr,qbar);
nand(b,k,clk,q);
nand(y,a,ybar);
nand(ybar,b,y,clr);

not(cbar,clk);

nand(c,y,cbar);
nand(d,ybar,cbar);
nand(q,c,qbar);
nand(qbar,d,clr,q);


endmodule
*/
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
module ripple_counter(q,qbar,j,k,clk,clr);
output [3:0]q,qbar;
input j,k,clk,clr;

nand(a,q[3],q[2],q[1]);
and(cr,a,clr);
jk_ff f1(q[0],qbar[0],j,k,cr,clk);
jk_ff f2(q[1],qbar[1],j,k,cr,q[0]);
jk_ff f3(q[2],qbar[2],j,k,cr,q[1]);
jk_ff f4(q[3],qbar[3],j,k,cr,q[2]);

endmodule

/*module ripple_sim;
reg j,k,clr,clk;
wire [3:0]q,qbar;
ripple_counter rip(q,qbar,j,k,clk,clr);
initial
clk=1'b0;
always #5 clk = ~clk;
initial
begin
j=1'b1; k=1'b1; clr=1'b0;
#2 clr=1'b1;
end
endmodule*/
