# Analytical Solutions

## Section Properties
C section with the values reported in [Starting Values](../StartingValues.m)

Total Area:

$A_{\text{tot}} = 2t_f b + t_w h = 160\text{mm}^2$

Center of gravity postion (x,y):

$\bar{x}_{\text{cg}} = \left[ \frac{b^2 t_f}{2t_f b + t_w h},0 \right] = [2.5,0]\text{mm}$

Moment of intertia along the x axis (thin wall semplification):

$I_{xx} = 2 (t_f b (\frac{h}{2})^2) + \frac{t_wh^3}{12} = 32000\text{mm}^4$

Moment of intertia along the y axis (no thin wall semplification

$I_{yy} = 2 (\frac{t_fb^3}{12} + t_fb(\frac{b}{2}-x_{cg})^2) = 4333.3\text{mm}^4$

Product of inertia due to symmetry:

$I_{xy} = 0$

Torsional Constant

$J = \frac{1}{3}(2bt_f^3 + ht_w^3) = 373.3 \text{mm}^4$

polar second moment:  
$I_{0} = I_{xx} + I_{yy} + A(x_s^2+y_s^2) = 45333\text{mm}^4$


## Shear Flow
    
![SheerFlow](../Images/sheerFlow.png)

Shear flow A-B:

$q_{_{AB}} = - \frac{S_yt_fh}{2I_{xx}} s_1$

$q_{_A} = 0 \frac{\text{N}}{\text{mm}}$

$q_{_B} = - \frac{S_yt_fh}{2I_{xx}} b = 1.25 \frac{\text{N}}{\text{mm}}$

Shear flow B-C:

$q_{_{BC}} = - \frac{S_yt_w}{2I_{xx}} (hs_2-s_2^2) - \frac{S_yt_fh}{2I_{xx}} b$

$q_{_C} = q_{_B} = - \frac{S_yt_fh}{2I_{xx}} b = 1.25  \frac{\text{N}}{\text{mm}}$

Shear flow C-D:

$q_{_{AB}} =  \frac{S_yt_fh}{2I_{xx}} s_3 - \frac{S_yt_fh}{2I_{xx}} b$

$q_{_{C}} = 0\frac{\text{N}}{\text{mm}}$

## Shear Center

Shear center on the axis of symmetry y =0

$\bar{x}_{sc} = [- \frac{t_fh^2b^2}{4I_{xx}}, 0] = [-5,0] \text{mm}$


## Deformations

Out-of-plane transverse displacement

$u'' = 0 \\
u' = 0 \\
u  = 0$

Transverse displacement

$v'' = -\frac{S_y(L-z)}{EI_{xx}}\\
v'=-\frac{S_y(Lz-\frac{z^2}{2})}{EI_{xx}}\\
v= -\frac{S_y(Lz^2-\frac{z^3}{3})}{2EI_{xx}} =-14.88 \text{mm}$  

Twist

$\varphi' = \frac{S_ye}{GJ}\\
\varphi = \frac{S_ye}{GJ}z = -0.0497 \text{rad}$

## Stresses
**Normal Stress:**  
z = 0, h=h/2  
$\sigma_z = \frac{S_y(L-z)}{I_{xx}}y = 62.50\text{MPa}$  

z = L/2, h=h/2  
$\sigma_z = \frac{S_y(L-z)}{I_{xx}}y = 31.25\text{MPa}$  
Distribution:  
| | |
| :---: | :---: |
| ![NormalStressZero](../Images/NormalStressZero.png) | ![NormalStressMid](../Images/NormalStressMid.png) |  

**Shear Stress xz**  
Maximum:  
$\tau_{max} = \frac{tSe}{J}$  
$\tau_{max,w} = 4.02 \text{MPa}$  
$\tau_{max,f} = 1.34 \text{MPa}$

Distribution
$\tau = \frac{q}{t}$  

A-B  
$\tau = -\frac{S_yhs}{2I_{xx}}$

B-C  
$\tau =  -\frac{S_y(hs_2-s_2^2)}{2I_{xx}} -\frac{S_yht_sb}{2I_{xx}t_w}$  

C-D  
$\tau = -\frac{S_yhs_3}{2I_{xx}} - -\frac{S_yhs_3}{2I_{xx}}$

![ShearStressDistribution](../Images/ShearStressDistribution.png)

## 8. Warping
From the formula:  
$w_s = -2A_R\frac{S_ye}{GJ}$  
Swept areas from the zero warping at symmetry line (0,0).  
$A_{R0B} = \frac{es_2}{2} = 50\text{mm}^2$  
$A_{RBA} = A_{R0B}-\frac{hs_2}{4} = -150\text{mm}^2$

Warping Componets in A and B:  
$w_B = -4.98\cdot10^{-3}\text{mm}$  
$w_A = 0.0150\text{mm}$



## 10. Comparative results:
 **Matlab**: Accurate results regarding bending and twisting. Is limited in functionality since it is an "ad-hoc" solution for a c section beam - works by calculating a replacement twist moment by distance from force vector to shear centre - would not work if force in x direction is added. 

 **ANSYS**: Accurate results if precation is used when meshing - otherwise the boundary condition create unreasonable result. A more general and usable solution as long as you are careful when interpreting the result.

 **Analytical**: The slowest solution and can be work intensive, but generally most correct. Easy to use as long as the right formula is used and the shape is simple and able to be approximated for a general universal solution (beam or the like). 

## 11. Buckling load:
### For length = L
**Euler**:  
One end fixed, one end free $l_e/L=2:\\ P_{cr}=\frac{\pi^2EI_{minimum}}{(Ll_e/L)^2}  = 748 \text{N}$

**Combined buckling**:  
One axis of symmetry, y_s=0 gives reduced form of combined buckling.  
warping constant:  
$\Gamma_R=\frac{e^2h^3t_w}{12}+h^2b(\frac{e^2}{2}-\frac{eb}{2}+\frac{b^2}{6})=1333333 \text{mm}^6$

Critical loads:  
$P_{cr(xx)}=\frac{\pi^2EI_{xx}}{(Ll_e/L)^2} = 5526 \text{N}$   
$P_{cr(yy)}=\frac{\pi^2EI_{yy}}{(Ll_e/L)^2} = 748 \text{N}$   
$P_{cr(\theta)}=\frac{A}{I_0}(GJ+\frac{\pi^2E\Gamma_R}{(Ll_e/L)^2}) = 36255\text{N}$      

Determinant = 0 =
$\begin{vmatrix}
P - P_{cr,xx} & -P x_s \\
-P x_s & I_0 - \dfrac{P - P_{cr,\theta}}{A}
\end{vmatrix} = 0$  
$P_{cr} = 5440 \text{N}$



**Local Buckling**:  
The local buckling is calculated using plate theory, viewing the beam as three separate plates. The web is approximated as having four simply supported ends, giving a K value of 3.6. The flanges is approximated as having three simply supported ends, and one free end - giving a K value of 0.385.  

The buckling load is given by the relationship:  
 $K*E*(\frac{h}{b})^2$  
 which gives the buckling value of:  
 $min(\sigma_{cr,flange},\sigma_{cr,web})$

 And a buckling load of:  
 $P=\sigma_cr \cdot A$

| **$P_{cr}$ [N]** | ***$L = 500\text{ mm}$*** | ***$L = 1000\text{ mm}$*** | ***$L = 2000\text{ mm}$*** |
| :--- | ---: | ---: | ---: |
| **Analytical, Euler (E)** | (E) | (E) | (E) |
| **Torsion (T)** | (T) | (T) | (T) |
| **Local (L)** | (L) | (L) | (L) |
| **Combined (C)** | (C) | (C) | (C) |

 


 
