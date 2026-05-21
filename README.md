# HexaTwin: HexaArm Dynamic Load Digital Twin
![RDT-HMI](image.png)
## Soon


[![Simulation](https://img.shields.io/badge/simulation-MATLAB%20%2B%20Simulink-orange)](#getting-started)
[![Focus](https://img.shields.io/badge/focus-dynamic%20load%20optimization-blue)](#main-goal)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-red.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![Domain](https://img.shields.io/badge/domain-HexaArm-green.svg)](#simulation-workspace-structure)

**A MATLAB/Simulink digital twin for HexaArm, built to evaluate and optimize dynamic loads across different trajectories, payload cases, and robotic arm configurations.**

HexaTwin is a simulation workspace for studying how trajectory shape, joint motion, robot configuration, and servo behavior affect the mechanical and dynamic loading of a 6-axis robotic arm. The repository combines Simulink models, MATLAB helper functions, trajectory utilities, and CAD geometry into one engineering-focused environment for analysis and optimization.

> **⚠️ ENGINEERING NOTE:** This repository is intended for simulation, analysis, and development work. Results from the digital twin should be validated before being used for real hardware decisions, safety-critical operation, or production deployment.

---

### Main Goal

The primary objective of this digital twin is **dynamic load optimization** for **HexaArm** under different motion and configuration scenarios.

Key use cases include:

- evaluating joint and link loads along different trajectories
- comparing different robotic arm configurations for the same motion task
- studying the effect of payload, velocity profile, and motion shaping on dynamic response
- supporting trajectory refinement to reduce peak loads and improve motion smoothness

---

### Simulation Workspace Structure

The repository is organized around a MATLAB/Simulink simulation workflow, supported by robot math utilities and CAD assets.

```text
.
├── matlab/
│   ├── DT_Simulator_main.slx
│   ├── Configuration/
│   ├── Icons/
│   ├── kinematics_an/
│   ├── lib/
│   ├── robotFunctions/
│   ├── servo_models/
│   ├── trajectory/
│   └── utils/
├── solidworks/
├── LICENSE
└── README_example.md
```

---

### 📦 Module Breakdown

The main working content is divided into two primary scopes: **MATLAB/Simulink models** and **CAD geometry assets**.

#### 1. MATLAB / Simulink Workspace
Located in `matlab/`. This is the main simulation environment for the HexaArm digital twin.

| Module | Role & Description |
| :--- | :--- |
| **`DT_Simulator_main.slx`** | **Main simulation entry point**. The primary Simulink model used to run the digital twin and evaluate robot behavior under different operating conditions. |
| **`trajectory`** | **Trajectory utilities**. Contains scripts and models for generating, processing, and shaping motion profiles used in load studies. |
| **`robotFunctions`** | **Robot math helpers**. Includes transformation, pose, and orientation helper functions used by the simulation workflow. |
| **`servo_models`** | **Actuator behavior models**. Contains servo-related simulation content used to study the influence of actuator dynamics on system response. |
| **`kinematics_an`** | **Kinematics analysis assets**. Used for robot motion and configuration analysis. |
| **`Configuration`** | **Model configuration**. Stores supporting configuration data and project-specific setup assets. |
| **`utils` / `lib` / `Icons`** | **Supporting assets**. Utility code, shared helpers, and visual assets used by the workspace. |

#### 2. CAD Geometry
Located in `solidworks/`. These files provide the geometry basis for the robotic arm structure.

| Module | Role & Description |
| :--- | :--- |
| **`Base.STEP`, `Link*.STEP`** | **Robotic arm geometry**. STEP models representing the base and links of the HexaArm assembly for mechanical reference and simulation integration. |

---

### Architectural Focus

HexaTwin is organized around a practical engineering workflow:

1. **Trajectory Definition**: Create or adjust candidate trajectories for the robotic arm.
2. **Configuration Evaluation**: Run the same or similar motion under different robot configurations.
3. **Dynamic Load Analysis**: Observe how joint motion, payload, and servo behavior change the loading profile.
4. **Optimization Loop**: Refine trajectories and configuration choices to reduce peak loads and improve overall motion quality.

---

### Getting Started

#### Prerequisites

*   **MATLAB**
*   **Simulink**
*   **Additional Toolboxes**: Depending on the local model setup, extra simulation or multibody-related toolboxes may be required.

### Open the Project

1.  **Open MATLAB** and set the repository root as the current folder, or add the repository folders to the MATLAB path.
2.  **Open the main model:**
    ```matlab
    open("matlab/DT_Simulator_main.slx")
    ```
3.  **Review supporting folders** such as `matlab/Configuration/`, `matlab/robotFunctions/`, and `matlab/trajectory/` if the model requires additional setup.

#### Working with the Repository

Source assets intended to be tracked include:

*   **Simulink models**: `.slx`
*   **MATLAB files**: `.m`, `.mlx`
*   **CAD geometry**: `.STEP`

Generated artifacts such as `slprj/`, Simulink cache files, autosaves, and temporary files should not be committed. The root `.gitignore` is configured to keep those generated files out of version control while preserving the real project sources.

---

### ⚠️ Disclaimer

This repository is an **engineering simulation workspace**. While it is intended to support realistic trajectory and load analysis for a robotic arm, simulation results must be independently validated before use in physical systems, design sign-off, or safety-related decisions.

---

#### License
This project is licensed under the **GNU GPL v3** - see the [LICENSE](LICENSE) file for details.