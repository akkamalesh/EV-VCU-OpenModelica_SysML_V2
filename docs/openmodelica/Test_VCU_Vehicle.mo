model Test_VCU_Vehicle
  // =========================================================================
  // 1. DIRECT SUBSYSTEMS (No UGV_FMU_Wrapper, No MCU Lag Stubs)
  // =========================================================================
  VCU_ControllerAndState vcu annotation(
    Placement(transformation(origin = {-37, -3}, extent = {{-53, -53}, {53, 53}})));

  Vehicle vehicle annotation(
    Placement(transformation(origin = {100, 20}, extent = {{-30, -30}, {30, 30}})));

  // =========================================================================
  // 2. TIME-SCHEDULED DRIVER & ROAD SCENARIO (5 Phases, 0..35 s)
  //    0 - 12 s : Flat launch (S3 -> S2, REQ-VCU-01, -02, -03, -04, -ELEC-01)
  //   12 - 16 s : Brake override vs. full throttle (REQ-VCU-08)
  //   16 - 20 s : 25 deg climb (S2 -> S3, REQ-VCU-03, -04)
  //   20 - 22 s : Stop settle / brake to < 1.0 m/s (prep for S4_PIVOT)
  //   22 - 28 s : Neutral pivot turn (S4, REQ-VCU-05, -SAFE-02)
  //   28 - 35 s : FL MCU fault injection (S7, REQ-SAFE-01)
  // =========================================================================
  Modelica.Blocks.Sources.RealExpression accel_cmd(
    y = if time < 20.0 then 1.0 else 0.0) "Full throttle 0-20 s, released for stop & pivot" annotation(
    Placement(transformation(origin = {-180, 90}, extent = {{-10, -10}, {10, 10}})));

  Modelica.Blocks.Sources.RealExpression brake_cmd(
    y = if (time >= 12.0 and time < 16.0) then 0.6
        elseif (time >= 20.0 and time < 22.0) then 0.8
        else 0.0) "Brake override 12-16 s; stop pulse 20-22 s" annotation(
    Placement(transformation(origin = {-180, 60}, extent = {{-10, -10}, {10, 10}})));

  Modelica.Blocks.Sources.RealExpression steer_cmd(
    y = if (time >= 22.0 and time < 28.0) then 0.5 else 0.0) "Pivot steer 22-28 s" annotation(
    Placement(transformation(origin = {-180, 30}, extent = {{-10, -10}, {10, 10}})));

  Modelica.Blocks.Sources.RealExpression theta_cmd(
    y = if (time >= 16.0 and time < 22.0) then 0.4363 else 0.0) "0 rad flat, 25 deg climb (16-22 s)" annotation(
    Placement(transformation(origin = {-180, 0}, extent = {{-10, -10}, {10, 10}})));

  Modelica.Blocks.Sources.Constant c_rr_val(k = 0.015) "Paved asphalt" annotation(
    Placement(transformation(origin = {-180, -30}, extent = {{-10, -10}, {10, 10}})));

  // =========================================================================
  // 3. BMS & MCU HEALTH STUBS (Direct Inputs to VCU)
  // =========================================================================
  Modelica.Blocks.Sources.BooleanConstant bms_k_pos_ok(k = true) annotation(
    Placement(transformation(origin = {-180, -70}, extent = {{-8, -8}, {8, 8}})));
  Modelica.Blocks.Sources.BooleanConstant bms_derate_off(k = false) annotation(
    Placement(transformation(origin = {-180, -95}, extent = {{-8, -8}, {8, 8}})));
  Modelica.Blocks.Sources.BooleanConstant bms_fault_off(k = false) annotation(
    Placement(transformation(origin = {-180, -120}, extent = {{-8, -8}, {8, 8}})));
  Modelica.Blocks.Sources.Constant bms_I_lim(k = 340.0) "Pulse discharge limit [A]" annotation(
    Placement(transformation(origin = {-180, -145}, extent = {{-8, -8}, {8, 8}})));
  Modelica.Blocks.Sources.Constant bms_T_meas(k = 303.15) "30 degC in Kelvin" annotation(
    Placement(transformation(origin = {-180, -170}, extent = {{-8, -8}, {8, 8}})));

  // Updated from 80.0 -> 70.2 Nm to match REQ-VCU-04 peak torque limit
  Modelica.Blocks.Sources.Constant mcu_trq_max[4](each k = 70.2) "Peak torque/corner [Nm]" annotation(
    Placement(transformation(origin = {-180, -200}, extent = {{-8, -8}, {8, 8}})));

  // Fault injection on FL corner [1] at t >= 28 s (REQ-SAFE-01)
  Modelica.Blocks.Sources.BooleanExpression mcu_flt_FL(
    y = time >= 28.0) annotation(
    Placement(transformation(origin = {-180, -230}, extent = {{-8, -8}, {8, 8}})));
  Modelica.Blocks.Sources.BooleanConstant mcu_flt_ok(k = false) annotation(
    Placement(transformation(origin = {-180, -255}, extent = {{-8, -8}, {8, 8}})));

equation
  // --- Driver & Road -> VCU & Vehicle ---
  connect(accel_cmd.y, vcu.accel_pedal);
  connect(brake_cmd.y, vcu.brake_pedal);
  connect(steer_cmd.y, vcu.steer_angle);
  connect(theta_cmd.y, vcu.theta);
  connect(theta_cmd.y, vehicle.theta);
  connect(c_rr_val.y, vehicle.c_rr);

  // --- BMS & MCU Stubs -> VCU ---
  connect(bms_k_pos_ok.y, vcu.K_pos_close);
  connect(bms_derate_off.y, vcu.derate_active);
  connect(bms_fault_off.y, vcu.fault_latched);
  connect(bms_I_lim.y, vcu.I_BMS_dis_lim);
  connect(bms_T_meas.y, vcu.T_meas);
  connect(mcu_trq_max.y, vcu.mcu_trq_avail_max);

  connect(mcu_flt_FL.y, vcu.mcu_fault[1]);
  connect(mcu_flt_ok.y, vcu.mcu_fault[2]);
  connect(mcu_flt_ok.y, vcu.mcu_fault[3]);
  connect(mcu_flt_ok.y, vcu.mcu_fault[4]);

  // --- Direct Torque Chain: VCU -> Vehicle ---
  connect(vcu.mcu_trq_cmd, vehicle.T_FL_FR_RL_RR);

  // --- Direct Feedback Loop: Vehicle -> VCU ---
  connect(vehicle.v_x, vcu.v_x);
  connect(vehicle.r, vcu.r);

  // =========================================================================
  // 4. AUTOMATED REQUIREMENT ASSERTIONS (OMEdit Messages Browser)
  // =========================================================================

  // 1. REQ-VCU-02: Eco Cruise (S2_ECO_2WD)
  //    100% torque to rear PMSMs (RL=3, RR=4); front IMs (FL=1, FR=2) FREEWHEEL
  if time >= 2.0 and time < 10.0 and vcu.state_id == 2 then
    assert(vcu.mcu_enable_cmd[1] == 2 and vcu.mcu_enable_cmd[2] == 2,
           "REQ-VCU-02 FAIL: Front IMs (FL, FR) not in FREEWHEEL (2) during Eco Cruise!");
    assert(vcu.mcu_enable_cmd[3] == 1 and vcu.mcu_enable_cmd[4] == 1,
           "REQ-VCU-02 FAIL: Rear PMSMs (RL, RR) not ACTIVE (1) during Eco Cruise!");
    assert(abs(vcu.mcu_trq_cmd[1]) <= 1e-3 and abs(vcu.mcu_trq_cmd[2]) <= 1e-3,
           "REQ-VCU-02 FAIL: Non-zero torque commanded to front IMs in Eco Cruise!");
  end if;

  // 2. REQ-VCU-03: AWD High-Torque (S3_AWD_TRQ)
  //    50/50 front/rear split; all 4 MCUs ACTIVE
  if time >= 16.0 and time < 22.0 and vcu.state_id == 3 then
    assert(vcu.mcu_enable_cmd[1] == 1 and vcu.mcu_enable_cmd[2] == 1 and
           vcu.mcu_enable_cmd[3] == 1 and vcu.mcu_enable_cmd[4] == 1,
           "REQ-VCU-03 FAIL: Not all 4 MCUs ACTIVE (1) during AWD High-Torque!");
    assert(abs((vcu.mcu_trq_cmd[1] + vcu.mcu_trq_cmd[2]) -
               (vcu.mcu_trq_cmd[3] + vcu.mcu_trq_cmd[4])) <= 0.5,
           "REQ-VCU-03 FAIL: Front/Rear torque split deviated from 50/50 in AWD!");
  end if;

  // 3. REQ-VCU-04: Torque Capacity Limits (Continuous check)
  //    Per-motor torque <= 70.2 Nm peak (skip t = 0.0 initialization)
  if time > 0.01 then
    assert(max(abs(vcu.mcu_trq_cmd)) <= 70.2 + 1e-3,
           "REQ-VCU-04 FAIL: Per-motor torque command exceeded 70.2 Nm peak limit!");
  end if;

  // 4. REQ-VCU-05: Skid-Steer Control & Pivot Steering (S4_PIVOT)
  //    Differential left/right torque (Delta T = T_R - T_L)
  if time >= 22.5 and time < 26.0 and vcu.state_id == 4 then
    assert(((vcu.mcu_trq_cmd[2] + vcu.mcu_trq_cmd[4]) -
            (vcu.mcu_trq_cmd[1] + vcu.mcu_trq_cmd[3])) * vcu.steer_angle >= -1e-2,
           "REQ-VCU-05 FAIL: Differential yaw torque polarity mismatches steer command!");
    assert(abs((vcu.mcu_trq_cmd[1] + vcu.mcu_trq_cmd[3]) +
               (vcu.mcu_trq_cmd[2] + vcu.mcu_trq_cmd[4])) <= 1.0,
           "REQ-VCU-05 FAIL: Net longitudinal torque not near zero during pivot steering!");
  end if;

  // 5. REQ-VCU-07: BMS Discharge Current Limit Enforcement (Continuous check)
  //    Sum of allocated DC current limits <= I_BMS_dis_lim (280-340 A pack limit)
  if time > 0.01 then
    assert(sum(vcu.mcu_dc_curr_lim) <= vcu.I_BMS_dis_lim + 1e-2,
           "REQ-VCU-07 FAIL: Sum of allocated MCU DC current limits exceeded BMS limit!");
  end if;

  // 6. REQ-SAFE-01: Per-Corner Fault Isolation (S7_FAULT)
  //    Fault forces S7_FAULT, disables MCUs (OFF), zeroes torque
  if time >= 28.1 then
    assert(vcu.state_id == 7,
           "REQ-SAFE-01 FAIL: Did not enter S7_FAULT on corner MCU fault!");
    assert(vcu.mcu_enable_cmd[1] == 0 and vcu.mcu_enable_cmd[2] == 0 and
           vcu.mcu_enable_cmd[3] == 0 and vcu.mcu_enable_cmd[4] == 0,
           "REQ-SAFE-01 FAIL: Not all MCUs commanded OFF (0) in S7_FAULT!");
    assert(max(abs(vcu.mcu_trq_cmd)) < 1e-3,
           "REQ-SAFE-01 FAIL: Torque not zeroed in S7_FAULT!");
  end if;
end Test_VCU_Vehicle;
