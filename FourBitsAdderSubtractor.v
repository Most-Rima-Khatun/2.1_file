module FourBitsAdderSubtractor(S,Cout,A,B,Cin);

input [3:0]A,B;
input Cin;
output [3:0]S;
output Cout;

xor(a,B[0],Cin);
xor(b,B[1],Cin);
xor(c,B[2],Cin);
xor(d,B[3],Cin);

FullAdder fa0(S[0],p,A[0],a,Cin);
FullAdder fa1(S[1],q,A[1],b,p);
FullAdder fa2(S[2],r,A[2],c,q);
FullAdder fa3(S[3],Cout,A[3],d,r);

endmodule

