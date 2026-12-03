% Matlab code to plot the shear stress on the section 
% Note that all the values are postive in this case and 
% the graph has it negative just for visulization purposes
clc
clear
close all

b = 20;
h = 40;
L = 1000;
Ixx = 32000;
Sy = -100;
tw = 3;
tf = 1;


web = 0:h;
flange = 0:b;

touAB = - Sy * h .* flange / ( 2* Ixx) * 10;
touBC = - Sy * (h .* web - web.^2) / (2 * Ixx) - Sy * tf * h * b / (2 * Ixx * tw) * 10;
touCD = (Sy * h .* flange / (2 * Ixx) - Sy * h * b / (2 *Ixx)) * 10;

figure("name","Shear Stress Distribution")
plot(0*ones(size(web)),h/2 - web,"b");
hold on
plot(flange,h/2*ones(size(flange)),"b");
plot(flange,-h/2*ones(size(flange)),"b");

plot(20 - flange,h/2 + touAB);
plot(-touBC,h/2-web);
plot(flange,-h/2 - touCD);