module add4(s,cout,a,b,cin);

output [3:0]s;
output cout;
input [3:0]a,b;
input cin;
wire w0,w1,w2,w3;

xor(w0,b[0],cin);
xor(w1,b[1],cin);
xor(w2,b[2],cin);
xor(w3,b[3],cin);

wire c1,c2,c3;
fadd f0(s[0],c1,a[0],w0,cin);
fadd f1(s[1],c2,a[1],w1,c1);
fadd f2(s[2],c3,a[2],w2,c2);
fadd f3(s[3],cout,a[3],w3,c3);

endmodule

