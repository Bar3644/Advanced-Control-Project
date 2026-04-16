%%
sys=smalg;
Q=[100 0 0 0;0 1 0 0;0 0 1 0;0 0 0 100000];
R=10e-8;
[Kgi,S,e] = lqi(sys,Q,R);
Kgi

sys1=smalb;
Q=[100 0 0 0;0 1 0 0;0 0 1 0;0 0 0 100000];
R=10e-8;
[Kbi,S,e] = lqi(sys1,Q,R);
Kbi