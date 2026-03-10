var y omega winfl infl i r g;
varexo dem_;

parameters beta kappa_w lambda_w thetaw epsilonw rhog phipi sigma phi alpha epsilon;

phipi       = 1.01; 
sigma       = 1.00;
beta        = 0.99;
rhog        = 0.75;
epsilon     = 9.00;
phi         = 5.00;
alpha       = 0.50;
epsilonw    = 4.50;
thetaw      = 0.75;
lambda_w    = (1-thetaw)/thetaw*(1-beta*thetaw)*(1/(1+epsilonw*phi));
kappa_w     = (sigma + phi/(1-alpha))*lambda_w;

model(linear);
y       = y(+1) - 1/sigma*r + g; 
infl    = winfl + alpha/(1-alpha)*(y - y(-1));
winfl   = beta*winfl(+1) + kappa_w*y - lambda_w*omega;
omega   = omega(-1) + winfl - infl;
g       = rhog*g(-1) + dem_;
r       = i - infl(+1);
i       = phipi*infl(+1);
end;

shocks;
var dem_;
stderr 0.01;
end;

stoch_simul(nograph);