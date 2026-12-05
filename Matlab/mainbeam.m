%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Main Program
% Beam FE-code for bending about 1-axis and St.Venant torsion
%
% Use SI units only
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
clc
clear 
close all

% Definitions and input data
L=2;		% Length [m]
E=7E+10;	% Youngs modulus [N/m2]
G=2.6923E+10;	% Shear modulus [N/m2]
xcg=[0.0025,0];  % Center of gravity (cg) postion of the section xy plane [m]
xsc=[-0.005,0]; % Sheer center (sc) position of the section xy plane [m]
Ixx=32000E-12;  % Moment of inertia about x-axis [m4]
Iyy=4333.3E-12; % Moment of inertia about y-axis [m4]
J=373.3E-12;	% Torsional constant [m4]
GJ=G*J;		% Torsional stiffness [Nm2]
A=160E-6;	% Cross-section area [m2]
ro=2700;	% Material density [kg/m3]

Itra=A*norm(xcg-xsc)^2; % Transport of polar moment from cg to sc
I0=Ixx+Iyy+Itra;        % Polar moment of inertia [m4]
J0=I0*ro;	        % Mass moment of inertia [kgm]

% Loads and masses
m=A*ro;	    % mass per unit length of elements [kg/m]
q=0;        % Distributed load [N/m]
qt=0;		% Distributed torque [Nm/m]
S=-100;         % Concentrated load at end of beam [N]
T=-0.5;		% Beam end torque [Nm]
P=-1.;		% Buckling load [N]

% Element input data
nelem=20;		% number of elements
le=L/nelem;		% length of elements for even distribution
ndof=3*(nelem+1);	% number of degrees of freedom
nnode=nelem+1;		% number of nodes

% Node coordinates
node_z=zeros(nnode,1);
for i=1:nnode
        node_z(i)=le*(i-1);
end

%% x direction
fprintf("XX \n\n")
EI=E*Ixx;       % Bending stiffness [Nm2]


% Assemble stiffness, load and initial stress matrix of the system
[K,Q,M,Ksigma]=assemble(le,EI,GJ,I0,A,J0,q,qt,S,T,m,P,ndof,nelem);

% Apply boundary conditions
% Remove locked dofs at x=0
% K,Q,M and Ksigma are now reduced and structural matrices formed
Ks=K(4:ndof,4:ndof);
Qs=Q(4:ndof);
Ms=M(4:ndof,4:ndof);
Ksigmas=Ksigma(4:ndof,4:ndof);

% Solve beam bending and torsion equation and present results

[defl,teta,fi,wmax,tmax,fimax]=bending(Ks,Qs,K,Q,nnode,node_z);

%solve for strain within elements
eta_node=S*L*(node_z)/E*Ixx;
Sigma_nodes=S*L*(node_z)/Ixx;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Solve beam buckling equation and plot results
% The torsional buckling modes will all give identical load factors
% pb is a matrix containing the buckling load factors, in ascending order
% ub is a matrix of corresponding buckling modes (as columns)
% (Column i of ub is buckling mode of buckling load (i,i) in pb)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
[pb,ub,bucklingLoadsXX,posTorsionXX]=buckle(Ks,Ksigmas,nnode,node_z);

%% y direction
fprintf("\n\n")
fprintf("YY \n\n")
EI=E*Iyy;       % Bending stiffness [Nm2]

% Assemble stiffness, load and initial stress matrix of the system
[K,Q,M,Ksigma]=assemble(le,EI,GJ,I0,A,J0,q,qt,S,T,m,P,ndof,nelem);

% Apply boundary conditions
% Remove locked dofs at x=0
% K,Q,M and Ksigma are now reduced and structural matrices formed
Ks=K(4:ndof,4:ndof);
Qs=Q(4:ndof);
Ms=M(4:ndof,4:ndof);
Ksigmas=Ksigma(4:ndof,4:ndof);

% Solve beam bending and torsion equation and present results

[defl,teta,fi,wmax,tmax,fimax]=bending(Ks,Qs,K,Q,nnode,node_z);

%solve for strain within elements
eta_node=S*L*(node_z)/E*Ixx;
Sigma_nodes=S*L*(node_z)/Ixx;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Solve beam buckling equation and plot results
% The torsional buckling modes will all give identical load factors
% pb is a matrix containing the buckling load factors, in ascending order
% ub is a matrix of corresponding buckling modes (as columns)
% (Column i of ub is buckling mode of buckling load (i,i) in pb)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
[pb,ub,bucklingLoadsYY,posTorsionYY]=buckle(Ks,Ksigmas,nnode,node_z);


bucklingLoads = [bucklingLoadsXX; bucklingLoadsYY];

buckYY = length(bucklingLoadsYY);
[bucklingLoadsSorted,Isp] = sort(bucklingLoads);


fprintf("\n\n")
fprintf("Ordered Buckling \n\n")
for i = 1:5
        if Isp(i) <= buckYY
                if any(Isp(i) == posTorsionXX)
                        fprintf("m = %2.f , F = %6.2f [N], Torsion YY\n",i,bucklingLoadsXX(Isp(i)));
                else
                        fprintf("m = %2.f , F = %6.2f [N], Bending YY\n",i,bucklingLoadsXX(Isp(i)));
                end
        else
                if any(Isp(i) == posTorsionYY)
                        fprintf("m = %2.f , F = %6.2f [N], Torsion XX\n",i,bucklingLoadsYY(Isp(i)-60));
                else
                        fprintf("m = %2.f , F = %6.2f [N], Bending XX\n",i,bucklingLoadsYY(Isp(i)-60));
                end     
        end
end

