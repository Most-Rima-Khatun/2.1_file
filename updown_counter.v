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
module updown_counter(q,qb,j,k,clk,clr,m);
output [2:0]q,qb;
input j,k,clk,clr,m;
wire m1,m2;


xor(m1,q[0],m);
xor(m2,q[1],m);

jk_ff f0(q[0],qb[0],j,k,clr,clk);
jk_ff f1(q[1],qb[1],j,k,clr,m1);
jk_ff f2(q[2],qb[2],j,k,clr,m2);

endmodule

/*module updownsim;
reg j,k,clk,clr,m;
wire [2:0]q;

updown_counter updown(q,qb,j,k,clk,clr,m);

initial
begin
j=1'b1; 
k=1'b1;
clr = 1'b0;
clk = 1'b0;
m=1'b0;
#2 clr = 1'b1;
#250 m = 1'b1;
end
always #5 clk = ~clk;
endmodule*/

