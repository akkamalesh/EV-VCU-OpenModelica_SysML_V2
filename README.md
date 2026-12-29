# Autonomous Electric UGV — Vehicle Control Unit (VCU) MBSE & Simulation

Model-Based Systems Engineering (MBSE) architecture and multi-phase OpenModelica verification for a 4-wheel skid-steer Autonomous Electric UGV Vehicle Control Unit (VCU).

This repository bridges **SysML v2** (CATIA Magic) and **Modelica** (OpenModelica) across the V-model: **Requirements → Functional Decomposition → Logical Architecture & Interfaces → Supervisory State Machine → Simulation Verification**.

---

## 1. Requirements & Verification Context

Six core VCU requirements are traced directly to `vcu_instance : VCU_ControllerAndState` via `«satisfy»` relationships and linked to the OpenModelica multi-phase testbench (`om_vcu_test`) via `«verification»` objectives.

![VCU Requirements and Verification View](docs/images/VCU_RequirementsVerifyView.jpg)

| Requirement ID | Domain | Summary |
| :--- | :--- | :--- |
| `req_vcu_02_eco` | Torque Allocation | Eco Cruise: 100% torque to rear PMSMs; front IMs `FREEWHEEL`. |
| `req_vcu_03_awd` | Torque Allocation | AWD High-Torque: 50/50 front/rear split; all 4 MCUs `ACTIVE`. |
| `req_vcu_04_trq_lim` | Torque Capacity | 29.2 Nm climb, 42.0 Nm flat launch, 70.2 Nm peak torque limits. |
| `req_vcu_05_yaw` | Skid-Steer Control | Closed-loop yaw control (`ΔT = T_R - T_L`) with pivot steering support. |
| `req_vcu_07_bms_lim` | Energy & Battery | Enforce BMS discharge limit on 400 V pack (27.92 kWh usable, 280–340 A). |
| `req_safe_01_fault` | Fault Handling | Disable faulted corner (`OFF`) and torque-limit opposite side. |

---

## 2. Logical Architecture & Interfaces (IBD / Interconnection View)

The VCU is modeled as a decoupled black-box controller (`VCU_ControllerAndState`) exposing six strongly typed SysML v2 ports that mirror the OpenModelica `VCU_FMU.fmu` interface boundary.

![VCU Controller and Interfaces View](docs/images/VCU_ControllerAndStateView.svg)

| Port Name | Direction | Port Definition | Key Signals / Purpose |
| :--- | :--- | :--- | :--- |
| `driverIn` | Input | `DriverCmdPort` | `accel_pedal`, `steer_angle`, `brake_pedal` |
| `bmsIn` | Input | `BmsFeedbackPort` | `K_pos_close`, `derate_active`, `fault_latched`, `I_BMS_dis_lim`, `T_meas` |
| `mcuIn` | Input | `McuFeedbackPort` | Per-corner `mcu_trq_avail_max`, `mcu_fault` flags (FL, FR, RL, RR) |
| `vehicleIn` | Input | `VehicleFeedbackPort` | Longitudinal speed `v_x`, yaw rate `r`, pitch angle `theta` |
| `mcuOut` | Output | `McuCommandPort` | Per-corner `mcu_trq_cmd`, `mcu_enable_cmd`, `mcu_dc_curr_lim` |
| `statusOut` | Output | `VcuStatusPort` | `state_id`, `hv_enable_req`, `derate_scale`, `brake_override_active` |

---

## 3. Functional Decomposition (Action Flow View)

Top-level propulsion control (`ControlPropulsion`) is decomposed into a strict sequential execution loop:

![ControlPropulsion Functional Decomposition](docs/images/ControlPropulsionView.svg)

1. **`monitorSystemHealth`**: Check BMS/MCU faults, cell temperature thresholds (`323.15 K` / `321.15 K`), and `brake_pedal > 0.05` override.
2. **`manageDriveMode`**: Execute the supervisory state machine (`S0_INIT`–`S7_FAULT`) and issue `hv_enable_req` and `mcu_enable_cmd`.
3. **`allocateAxleTorque`**: Compute Eco 2WD / AWD 50-50 / Pivot torque splits and budget `I_BMS_dis_lim` across active MCUs.
4. **`computeCornerTorque`**: Apply the 4-corner skid-steer yaw mixer (`FL`, `FR`, `RL`, `RR`) and clamp commands against `mcu_trq_avail_max[i]`.

---

## 4. Behavioral Architecture (Supervisory State Machine)

`VCU_StateMachine` manages transitions across initialization, standby, Eco 2WD, AWD high-torque, active pivot steering, thermal derating with hysteresis (`323.15 K` entry / `321.15 K` exit), and latched fault isolation.

![VCU State Machine View](docs/images/VCU_StateMachineView.jpg)

| State | ID | Description & Key Outputs |
| :--- | :--- | :--- |
| `S0_INIT` | 0 | Safe initialization; `hv_enable_req = true`, all MCUs `OFF`. |
| `S1_STANDBY` | 1 | Ready for HV closure; zero torque commanded. |
| `S2_ECO_2WD` | 2 | Rear PMSMs `ACTIVE`, front IMs `FREEWHEEL` for paved cruise. |
| `S3_AWD_TRQ` | 3 | All 4 MCUs `ACTIVE` for low-speed or steep-grade torque demand. |
| `S4_PIVOT` | 4 | Active skid-steer pivot support at near-zero longitudinal speed. |
| `S6_DERATE` | 6 | Thermal derating active (`derate_scale = 0.5`) when `T_meas >= 323.15 K`. |
| `S7_FAULT` | 7 | Safe state on any MCU/BMS fault; `hv_enable_req = false`, all MCUs `OFF`. |

---

## 5. Verification & Simulation (OpenModelica)

The behavioral and interface models are implemented in OpenModelica (`openmodelica/`) and verified via `Test_VCU_Vehicle.mo` across a 35 s multi-phase scenario covering Eco 2WD cruise, AWD climb, pivot steering, brake override, thermal derating, and `S7_FAULT` isolation.

### Repository Contents
* `docs/sysml_v2/` — Modular SysML v2 textual models (`VCU_TypesAndPorts.sysml`, `VCU_Behavior.sysml`, `VCU_Requirements.sysml`, `VCU_Functions.sysml`).
* `docs/images/` — Exported CATIA Magic SysML v2 diagrams.
* `openmodelica/` — Modelica source models and verification testbench.
