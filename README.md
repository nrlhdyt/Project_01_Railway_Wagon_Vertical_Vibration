# Project_01_Railway_Wagon_Vertical_Vibration
MATLAB and Simulink modelling of railway wagon vertical vibration using a mass–spring–damper system, including free-vibration analysis and parameter sensitivity studies.
# Railway Wagon Vertical Vibration Analysis

**Project 01 | MATLAB & Simulink Railway Engineering Portfolio**

## 1. Project Overview

This project investigates the vertical vibration behaviour of a simplified railway wagon suspension system using MATLAB and Simulink.

The wagon suspension is represented by a single-degree-of-freedom (SDOF) mass–spring–damper system. The model is used to study free-vibration response and investigate how suspension stiffness, damping coefficient, and initial displacement influence the dynamic behaviour of the system.

The main objective is to develop practical skills in mathematical modelling, numerical simulation, dynamic response analysis, and engineering interpretation using MATLAB and Simulink.

## 2. Engineering Objectives

- Formulate the mathematical model of a simplified railway wagon suspension system.
- Derive the governing equation of motion.
- Calculate natural frequency, critical damping coefficient, and damping ratio.
- Implement the free-vibration model in MATLAB using `ode45`.
- Investigate the effects of suspension stiffness, damping coefficient, and initial displacement.
- Develop the corresponding dynamic model in Simulink.
- Compare MATLAB and Simulink simulation responses.
- Interpret the results from a railway engineering perspective.

## 3. Mathematical Model

The system is represented by a single-degree-of-freedom mass–spring–damper model.

The governing equation for free vibration is:

\[
m\ddot{x}+c\dot{x}+kx=0
\]

Where:

| Parameter | Description | Unit |
|---|---|---|
| \(m\) | Equivalent mass | kg |
| \(c\) | Damping coefficient | Ns/m |
| \(k\) | Suspension stiffness | N/m |
| \(x\) | Displacement | m |
| \(\dot{x}\) | Velocity | m/s |
| \(\ddot{x}\) | Acceleration | m/s² |

The damping ratio is calculated using:

\[
\zeta=\frac{c}{2\sqrt{km}}
\]

## 4. Baseline Simulation Parameters

The following illustrative parameters are used for the initial simulation:

| Parameter | Symbol | Value |
|---|---|---:|
| Equivalent mass | \(m\) | 10,000 kg |
| Suspension stiffness | \(k\) | 1,000,000 N/m |
| Damping coefficient | \(c\) | 30,000 Ns/m |
| Initial displacement | \(x_0\) | 0.01 m |
| Initial velocity | \(v_0\) | 0 m/s |

**Note:** These are illustrative modelling parameters and should not be interpreted as verified specifications of a particular railway wagon.

## 5. Simulation Methodology

### MATLAB

MATLAB is used to:

- Solve the governing differential equation using `ode45`.
- Calculate displacement, velocity, and acceleration.
- Determine the system's natural frequency and damping characteristics.
- Perform parameter sensitivity analysis.
- Generate plots for engineering interpretation.

### Simulink

Simulink is used to implement the mass–spring–damper system using integrator and mathematical operation blocks.

The Simulink model provides a block-diagram representation of the system dynamics and enables comparison with the MATLAB numerical solution.

## 6. Parameter Sensitivity Analysis

The project investigates three main parameters:

1. **Suspension stiffness:** Examines how changes in stiffness influence vibration frequency and dynamic response.
2. **Damping coefficient:** Investigates how different damping levels affect oscillation amplitude and decay rate.
3. **Initial displacement:** Examines the influence of different initial conditions on free-vibration response.

## 7. Tools and Technologies

- MATLAB
- Simulink
- MATLAB ODE Solver (`ode45`)
- GitHub

## 8. Project Structure

```text
Project_01_Railway_Wagon_Vertical_Vibration/
│
├── README.md
│
├── MATLAB/
│   ├── Project01_FreeVibration.m
│   └── Project01_SensitivityAnalysis.m
│
├── Simulink/
│   └── Railway_Wagon_Vibration.slx
│
├── Results/
│   ├── Displacement_Response.png
│   ├── Velocity_Response.png
│   ├── Acceleration_Response.png
│   └── Sensitivity_Analysis/
│
├── Documentation/
│   └── Project_01_Railway_Wagon_Vertical_Vibration.pdf
│
└── References/
```

## 9. Model Assumptions and Limitations

This project uses a simplified linear SDOF model with the following assumptions:

- The suspension stiffness is linear and constant.
- The damping coefficient is viscous and constant.
- The equivalent mass remains constant.
- The system is analysed in the vertical direction only.
- The initial free-vibration analysis assumes no external excitation after the initial conditions are applied.
- Nonlinear suspension behaviour, wheel–rail contact dynamics, and multi-body interactions are not included.

Therefore, this model provides an introductory investigation of railway wagon vertical vibration rather than a complete representation of actual railway vehicle dynamics.

## 10. Project Status

**Project 01 – Railway Wagon Vertical Vibration Analysis**

The project covers mathematical formulation, MATLAB numerical simulation, parameter sensitivity analysis, and Simulink modelling.

Further development includes final verification of MATLAB–Simulink comparison results, refinement of technical documentation, and preparation of the final portfolio deliverables.

## 11. Author

Railway Engineering | MATLAB & Simulink Portfolio

Focus Areas:
- Railway Vehicle Dynamics
- Rolling Stock Engineering
- Mechanical Vibration Analysis
- Dynamic System Modelling
- Numerical Simulation

