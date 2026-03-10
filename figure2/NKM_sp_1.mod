var y infl i r g omega inflw;
varexo dem_;

parameters beta kappa rhog phipi sigma phi alpha theta epsilon;

phipi       = 1.00001; 
sigma       = 1.00;
beta        = 0.99;
rhog        = 0.75;
epsilon     = 9.00;
theta       = 0.75;
phi         = 5.00;
alpha       = 0.25;
kappa       = (sigma+phi/(1-alpha)+alpha/(1-alpha))*(1-theta)/theta*(1-beta*theta)*(1/(1+epsilon*alpha/(1-alpha)));

model(linear);
y       = y(+1) - 1/sigma*r + g; 
infl    = beta*infl(+1) + kappa*y;
g       = rhog*g(-1) + dem_;
r       = i - infl(+1);
i       = phipi*infl(+1);
omega   = (sigma+phi/(1-alpha))*y;
inflw     = omega - omega(-1) - infl; 
end;

shocks;
var dem_;
stderr 0.01;
end;

stoch_simul(nograph);