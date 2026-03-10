%% THIS FILE REPRODUCES FIGURE 2 IN "The Effect of Capacity Constraints on the Slope of the Phillips Curve" by Martin B. Holm, Lars O. Lerdalen and David Vines

%% RUN DYNARE FILES

addpath c:\dynare\matlab % change this to wherever you have put dynare on your computer
dynare NKM_sp_1
dynare NKM_sp_2

dynare NKM_sw_1
dynare NKM_sw_2

dynare NKM_swp_1
dynare NKM_swp_2

dynare NKM_rot_1
dynare NKM_rot_2

close all; clear; clc;

%% FIGURE 2a: demand shock - Calvo price stickiness

time = (0:39)./4;
figure()

hold on
load("NKM_sp_1_results.mat")
plot(time,oo_.irfs.infl_dem_*100,'k','LineWidth',2)
load("NKM_sp_2_results.mat")
plot(time,oo_.irfs.infl_dem_*100,'--','color',[0.8500 0.3250 0.0980],'LineWidth',2)
set(gca,'Box','on','FontSize',12) 
xlabel('Years')
xlim([0 5])
yticks([0])
xticks([0 1 2 3 4 5])
legend({'Benchmark','More diminishing returns'},'Fontsize',16)
legend('Box','off')
grid()

print('irf_pi_sp.eps', '-depsc')


%% FIGURE 2b: demand shock - rotemberg price stickiness

time = (0:39)./4;
figure()
hold on
load("NKM_rot_1_results.mat")
plot(time,oo_.irfs.infl_dem_*100,'k','LineWidth',2)
load("NKM_rot_2_results.mat")
plot(time,oo_.irfs.infl_dem_*100,'--','color',[0.8500 0.3250 0.0980],'LineWidth',2)
set(gca,'Box','on','FontSize',12) 
xlabel('Years')
xlim([0 5])
yticks([0])
xticks([0 1 2 3 4 5])
grid()


print('irf_pi_rot.eps', '-depsc')


%% FIGURE 2c: demand shock - sticky wages

time = (0:39)./4;
figure()
hold on
load("NKM_sw_1_results.mat")
plot(time,oo_.irfs.infl_dem_*100,'k','LineWidth',2)
load("NKM_sw_2_results.mat")
plot(time,oo_.irfs.infl_dem_*100,'--','color',[0.8500 0.3250 0.0980],'LineWidth',2)


plot(time,zeros(length(time),1),'k--','LineWidth',1)
set(gca,'Box','on','FontSize',12) 
xlabel('Years')
xlim([0 5])
yticks([0])
xticks([0 1 2 3 4 5])
grid()

print('irf_pi_sw.eps', '-depsc')


%% FIGURE 2d: demand shock - sticky wages and prices

time = (0:39)./4;
figure()
hold on
load("NKM_swp_1_results.mat")
plot(time,oo_.irfs.infl_dem_*100,'k','LineWidth',2)
load("NKM_swp_2_results.mat")
plot(time,oo_.irfs.infl_dem_*100,'--','color',[0.8500 0.3250 0.0980],'LineWidth',2)
set(gca,'Box','on','FontSize',12) 
xlabel('Years')
xlim([0 5])
yticks([0])
xticks([0 1 2 3 4 5])
grid()

print('irf_pi_swp.eps', '-depsc')

