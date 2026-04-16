%%
%Digitizing the telescope state equations
A = [0 1;0 -0.023894862];
B = [0;10*0.238948626];
C = [1 0];
D = 0;
[Ad,Bd] = c2d(A,B,0.0005);
sst = ss(A,B,C,D);

sgbd = ss(Ad,Bd,C,D,0.0005);

Ab = [0 1;0 -0.022371364];
Bb = [0;10*0.22371364];
C = [1 0];
D = 0;
ssb = ss(Ab,Bb,C,D);
[Adb,Bdb] = c2d(Ab,Bb,0.0005);

sggd = ss(Adb,Bdb,C,D,0.0005);


syms ra ka la bm j
ra = 0.365;
ka=0.123;
bm=0;
la=0.000161;
j=0.000134;
Mc = [0.10824 0];
Ma = [(-ra/la) (-ka/la);0*(ka/j) 0*(-bm/j)];
Mb = [(1/la); 0];
Mota = ss(Ma,Mb,Mc,0)
[Mad,Mbd]=c2d(Ma,Mb,0.0005);
Motd = ss(Mad,Mbd,Mc,0,0.0005);

kalel=Motd*sggd;
kalel1=Motd*sgbd;
smalg=minreal(kalel);
smalb=minreal(kalel1);

Q=[1 0 0;0 1 0;0 0 1];%small.c'*small.c;
R=10e-08;
[K]=dlqr(smalg.a,smalg.b,Q,R);

Q=[1 0 0;0 1 0;0 0 1];%%small1.c'*small1.c;%%[T (T^2)/2 (T^3)/6;(T^2)/2 (T^3)/3 (T^4)/8;(T^3)/6 (T^4)/8 (T^5)/20 ];%%;
R=10e-8;
[K1]=dlqr(smalb.a,smalb.b,Q,R);

Cont=rank([kalel.b kalel.a*kalel.b (kalel.a)^2*kalel.b])
Contr=rank([smalg.b smalg.a*smalg.b (smalg.a)^2*smalg.b])
Cont1=rank([kalel1.b kalel1.a*kalel1.b (kalel1.a)^2*kalel1.b])
