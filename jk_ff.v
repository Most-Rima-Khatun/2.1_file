module rippleCounter(q,qb,j,k,clk,clr);
input j,k,clk,clr;
output [3:0]q,qb;

jk_ff j0(q[0],qb[0],j,k,clk,clr);
jk_ff j1(q[1],qb[1],j,k,q[0],clr);
jk_ff j2(q[2],qb[2],j,k,q[1],clr);
jk_ff j3(q[3],qb[3],j,k,q[2],clr);

endmodule


module modcounterSim;
reg j,k,clk,clr;
wire [3:0]q,qb;
rippleCounter rc (q,qb,j,k,clk,clr);
initial
begin
j = 1'b1;
k = 1'b1;
clk = 1'b0;
clr = 1'b0;
#2 clr = 1'b1;//release clear after reset
end
always #10 clk = ~clk;//toggle clock every 10 time units
always @(negedge clk)
begin
if(q == 4'b1010)//detect when q == 1010 (decimal 10) and clear the counter
begin 
clr = 1'b0;
#2 clr = 1'b1;
end
end
endmodule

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
