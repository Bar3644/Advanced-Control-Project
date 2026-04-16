%%
A = small.a;
B1 = [1;1;1];
C = small.c;
Rw=10e-8;
Rv=10e-8;
M=eye(3);
N=10000;
disp('   k   Gains')
for k = 1:N
    Gt =M*C'*inv(C*M*C' + Rv);
    P=M-Gt*C*M;
    M=A*P*A'+ B1*Rw*B1';
    [k,Gt']
end

A = small1.a;
B1 = [1;1;1];
C = small1.c;
Rw=10e-8;
Rv=10e-8;
M=eye(3);
N=10000;
disp('   k   Gains')
for k = 1:N
    Gb =M*C'*inv(C*M*C' + Rv);
    P=M-Gb*C*M;
    M=A*P*A'+ B1*Rw*B1';
    [k,Gb']
end
    