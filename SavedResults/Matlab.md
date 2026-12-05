# Matlab Solutions
C section with the values reported in [Starting Values \
Number of elements = 5\
Loads:\
    1. $S_y = -100\, \text{N}$\
    2. $T = S_ye = -0.5 \,\text{Nm}$
    

## Deformation
Deformation at  z = L:

$u =\text{N/A}$ 

$v = -14.88 \,\text{mm}$

$\varphi = -0.0497 \,\text{rad}$


## Strain Energy
Strain energy (Strain enrg SENE) $= 756.48 \,\text{Nmm}$


## 12. Buckling Loads
Loads mode 1 L =1m:  
$F = 5527  \text{N}$
Torsional Buckling
$F = 35472 \text{N}$
   

Loads Mode 1 L =2m:
$F = 1381.74  \text{N}$  
Torsional Buckling
$F = 35472 \text{N}$

Note the lowest value of this buckling is only in using $I_{xx}$ since there is no displacemente in the x direction in the matlab solver it will not give the minimum buckling force in this case.  


| MatLab | 500 mm | 1000 mm | 2000 mm |
| :--- | :---: | :---: | :---: |
| **$P_{cr1}$ (mode)** | 22107 (E) | 5527 (E) | 1382 (E) |
| **$P_{cr2}$ (mode)** | 35472 (T) | 35472 (T)| 12436 (E)|
| **$P_{cr3}$ (mode)** | 35472 (T)| 35472 (T)| 34544 (E)|
| **$P_{cr4}$ (mode)** | 35472 (T) | 35472 (T)| 35472 (T) |
| **$P_{cr5}$ (mode)** | 35472 (T) | 35472 (T)| 35472 (T) |


