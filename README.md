# Advanced Control Project – Dual Axis Projectile Defense System

A university **Advanced Control Systems** project focused on designing and simulating a **dual-axis automated gun platform** capable of tracking and intercepting incoming projectiles.

This repository contains MATLAB scripts, Simulink models, reports, controller comparisons, and supporting material developed during the project.

---

## Project Overview

The objective of this project was to model, control, and simulate a two-degree-of-freedom turret system with:

- **Base rotation axis** (horizontal tracking)
- **Gun elevation axis** (vertical aiming)

The platform was designed to automatically align with moving targets and simulate defensive interception of incoming projectiles.

The project combines **dynamic system modeling**, **state-space control**, **digital control**, and **intelligent control methods**.

---

## Control Methods Implemented

This repository includes multiple controller approaches for comparison and performance evaluation:

### Classical Control
- PID Control

### Optimal Control
- LQR (Linear Quadratic Regulator)
- LQI (Linear Quadratic Integral)

### Intelligent / AI-Based Control
- Fuzzy Logic Control
- ANN-assisted control models
- Hybrid controller comparisons

### Estimation / Filtering
- Kalman Gain calculations
- Observer-based methods

---

## Repository Contents

```text
ADV_proj/
│── *.slx                      # Simulink models
│── lqi.m                      # LQI controller design
│── Digi.m                     # Digital state-space conversion
│── Kalman_gains.m            # Kalman filter gains
│── PID_new.slx               # PID implementation
│── LQR_V1.slx                # LQR controller
│── ADV_fuzzy.slx             # Fuzzy controller
│── Compare_LQI_ANN_Fuzzy.slx # Controller comparison
│── Membership/*.fis          # Fuzzy logic membership functions
│── *.pdf                     # Project reports
│── Pictures.pptx             # Presentation material
