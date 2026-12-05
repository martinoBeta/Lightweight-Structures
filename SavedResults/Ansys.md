# Ansys Solutions
Mesh Parameters: \
X = 5\
Y = 1\
number = 2 

## Deformation
Deformation at (0,h/2,L) ansys coordinates system or (0,0,L) in our defined system:

$u = 0.91 \cdot 10^{-6}\,\text{mm}$ 

$v = -15.14 \,\text{mm}$

$\varphi = -0.0470 \,\text{rad}$

Max deformation at z = L:

$u = 0.94\,\text{mm}$ 

$v = -16.07 \,\text{mm}$

$\varphi = -0.0471 \,\text{rad}$
 
## Strain Energy
Strain energy (Strain enrg SENE) $= 756.97 \text{Nmm}$

## Work
Force work $=0.5Sv = 0.8035\text{J}$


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
Maximum warping (z) $= 0.45 \,\text{mm}$

| | |
| :---: | :---: |
| ![warping](../Figures/AnsysUZ.png) | ![warping](../Figures/AnsysUZGraph.png) |

Simulated warping is higher than the analytical solution. Since St venant only applies to pure torsion without boundary conditions

## Normal Stress at Max Warping
From (0,h,0) to (0,h,L)
![NormaStresswarping](../Figures/greatestWarping0L.png)

The smaller the mesh the further the linear correct section gets pushed toward the Z = 0;


## Buckling
### Length = 1L
| Euler| Torsional|Local|
| :---: | :---: |:---: |
| ![Euler](../Figures/AnsysEulerL.png) | ![Torsional](../Figures/AnsysTorsionalL.png) | ![LOCAL](../Figures/AnsysLocalLCrap.png) |


### Length = 2L
| Euler| Torsional|Local|
| :---: | :---: |:---: |
| ![Euler](../Figures/AnsysEuler2L.png) | ![Torsional](../Figures/AnsysTorsional2L.png) | ![LOCAL](../Figures/AnsysLocal2LCrap.png) |


| ANSYS | 500 mm | 1000 mm | 2000 mm |
| :--- | :---: | :---: | :---: |
| **$P_{cr1}$ (mode)** | 3044 (E)| 764 (E) | 191 (E) |
| **$P_{cr2}$ (mode)** | 17561 (C) | 5315 (C) | 1369 (E)|
| **$P_{cr3}$ (mode)** | 20782 (L)  | 6818 (E) | 1716 (E)|
| **$P_{cr4}$ (mode)** | 21794 (C)| 18571 (E/C) | 4749 (E) |
| **$P_{cr5}$ (mode)** | 26200 (E)| 21313 (C/L) | 9251 (E)|
