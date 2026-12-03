# Ansys Solutions
Mesh Parameters: \
X = 5\
Y = 1\
number = 2 

## Deformation
Deformation at (0,h/2,L) ansys coordinates system or (0,0,L) in our defined system:

$
u = 0.91 \cdot 10^{-6}\,\text{mm}
$ 

$
v = -15.14 \,\text{mm}
$

$
\varphi = -0.0470 \,\text{rad}
$

Max deformation at z = L:

$
u = 0.94\,\text{mm}
$ 

$
v = -16.07 \,\text{mm}
$

$
\varphi = -0.0471 \,\text{rad}
$
 
## Strain Energy
Strain energy (Strain enrg SENE) $= 756.97 \,\text{Nmm}$


## Normal and shear stress
 postion z = L/2:


 **Normal**\
![NormalStressAnsys](../Figures/AnsysNormalStressMid.png)

**Shear Stress**
| | |
| :---: | :---: |
| ![ShearStressAnsys](../Figures/AnsysShearStressXZMid.png) | ![ShearStressAnsys](../Figures/AnsysShearStressYZMid.png) |

**Graph**
![NormalAndShearStressAnsys](../Figures/AnsysNormalAndShearStressGraphMid.png)


 postion z = 0:

 **Normal**\
![NormalStressAnsys](../Figures/AnsysNormalStressZero.png)

**Shear Stress**

| | |
| :---: | :---: |
| ![ShearStressAnsys](../Figures/AnsysShearStressXZZero.png) | ![ShearStressAnsys](../Figures/AnsysShearStressYZZero.png) |

**Graph**
![NormalAndShearStressAnsys](../Figures/AnsysNormalAndShearStressGraphZero.png)

## Warping
Maximum warping (z) $ = 0.45 \,\text{mm}$

| | |
| :---: | :---: |
| ![warping](../Figures/AnsysUZ.png) | ![warping](../Figures/AnsysUZGraph.png) |


 10:
 Comparative results:
 Matlab: Accurate results regarding bending and twisting. Is limited in functionality since it is an "ad-hoc" solution for a c section beam - works by calculating a replacement twist moment by distance from force vector to shear centre - would not work if force in x direction is added. 

 ANSYS: Accurate results if precation is used when meshing - otherwise the boundary condition create unreasonable result. A more general and usable solution as long as you are careful when interpreting the result.

 Analytical:
 The slowest solution and can be work intensive, but generally most correct. Easy to use as long as the right formula is used and the shape is simple and able to be approximated for a general universal solution (beam or the like). 

11:
Buckling load:
Euler:
One end fixed, one end free - l_e/l=2 =>
P_cr=pi^2EI/(L*l_e/L)^2=
pi^2*70,000*32000E-12/(1*2)^2=5.526978464610041e+03

Combined buckling:
One axis of symmetry, y_s=0 gives reduced form of combined buckling.
P_cr(xx)=pi^2*E*i_xx/(L*l_eff/L)^2
P_cr(yy)=pi^2*E*i_yy/(L*l_eff/L)^2
P_cr(theta)=A/I_0(GJ+pi^2ET/(L*l_eff/L)^2) =>
P_cr(xx)=5.526978464610041e+03
P_cr(yy)=7.484392431467090e+02

Pcr_theta=3.628464166372893e+04

for det(P-Pcr(xx),-pxs;
-Px_s, I0-(P-Pcr(theta))/A) = 0 =>
P=5.442245801564230e+03
