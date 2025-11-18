module FullAdder(S,Cout,A,B,Cin);
input A,B,Cin;
output S,Cout;
HalfAdder hf1 (m,n,A,B);
HalfAdder hf2 (S,k,m,Cin);
or(Cout,n,k);
endmodule
