%%
A = smalg.a;
B1 = [1;1;1];
C = smalg.c;
Rw=10e-8;
Rv=10e-8;
M=eye(3);
N=10000;
disp('   k   Gains')
for k = 1:N
    Gg =M*C'*inv(C*M*C' + Rv);
    P=M-Gg*C*M;
    M=A*P*A'+ B1*Rw*B1';
    [k,Gg']
end

A = smalb.a;
B1 = [1;1;1];
C = smalb.c;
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
    