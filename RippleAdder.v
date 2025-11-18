module RippleAdder(S,Cout,A,B,Cin);
input[3:0] A,B;
input Cin;
output[3:0]S;
output Cout;
FullAdder fa0(S[0],a,A[0],B[0],Cin);
FullAdder fa1(S[1],b,A[1],B[1],a);
FullAdder fa2(S[2],c,A[2],B[2],b);
FullAdder fa3(S[3],Cout,A[3],B[3],c);
endmodule

