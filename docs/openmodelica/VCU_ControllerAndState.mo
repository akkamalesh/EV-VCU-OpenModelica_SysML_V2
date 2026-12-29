model VCU_ControllerAndState
  // =========================================================================
  // 2. INPUT PORTS (Left Edge)
  // =========================================================================
  // Driver / ROS 2
  // Vehicle Plant Feedback
  Modelica.Blocks.Interfaces.RealInput v_x annotation(
    Placement(transformation(origin = {-240, 20}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-94, 58}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Interfaces.RealInput r annotation(
    Placement(transformation(origin = {-240, -10}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-94, 46}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Interfaces.RealInput theta annotation(
    Placement(transformation(origin = {-240, -40}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-94, 34}, extent = {{-4, -4}, {4, 4}})));
  // BMS Feedback (Matches StateGraph_BMS outputs & units!)
  Modelica.Blocks.Interfaces.BooleanInput K_pos_close annotation(
    Placement(transformation(origin = {-240, -70}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-93, 21}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Interfaces.BooleanInput derate_active annotation(
    Placement(transformation(origin = {-240, -100}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-93, 5}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Interfaces.BooleanInput fault_latched annotation(
    Placement(transformation(origin = {-240, -130}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-93, -11}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Interfaces.RealInput I_BMS_dis_lim annotation(
    Placement(transformation(origin = {-240, -160}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-93, -25}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Interfaces.RealInput T_meas "Cell temp [K] (323.15 K = 50 C)" annotation(
    Placement(transformation(origin = {-240, -190}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-93, -39}, extent = {{-5, -5}, {5, 5}})));
  // MCU Feedback (4 corners: FL=1, FR=2, RL=3, RR=4)
  Modelica.Blocks.Interfaces.RealInput mcu_trq_avail_max[4] annotation(
    Placement(transformation(origin = {-240, -220}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-93, -53}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Interfaces.BooleanInput mcu_fault[4] annotation(
    Placement(transformation(origin = {-240, -250}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {-93, -69}, extent = {{-5, -5}, {5, 5}})));
  // =========================================================================
  // 3. OUTPUT PORTS (Right Edge)
  // =========================================================================
  Modelica.Blocks.Interfaces.RealOutput mcu_trq_cmd[4] annotation(
    Placement(transformation(origin = {240, -40}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {91, 29}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Interfaces.IntegerOutput mcu_enable_cmd[4] "0=OFF, 1=ACTIVE, 2=FREEWHEEL" annotation(
    Placement(transformation(origin = {240, 20}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {91, 47}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Interfaces.RealOutput mcu_dc_curr_lim[4] annotation(
    Placement(transformation(origin = {240, -100}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {91, 11}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Interfaces.IntegerOutput state_id annotation(
    Placement(transformation(origin = {240, 80}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {91, 67}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Interfaces.BooleanOutput hv_enable_req annotation(
    Placement(transformation(origin = {240, 110}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {91, 87}, extent = {{-7, -7}, {7, 7}})));
  // =========================================================================
  // 4. STATEGRAPH STEPS (Top Half of Canvas — Arranged Left to Right)
  // =========================================================================
  Modelica.StateGraph.InitialStep S0_INIT(nIn = 1, nOut = 1) annotation(
    Placement(transformation(origin = {-192, 132}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal S1_STANDBY(nIn = 1, nOut = 2) annotation(
    Placement(transformation(origin = {-114, 132}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal S2_ECO_2WD(nIn = 2, nOut = 4) annotation(
    Placement(transformation(origin = {-42, 132}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal S3_AWD_TRQ(nIn = 3, nOut = 4) annotation(
    Placement(transformation(origin = {32, 132}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal S4_PIVOT(nIn = 2, nOut = 2) annotation(
    Placement(transformation(origin = {100, 132}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal S6_DERATE(nIn = 2, nOut = 2) annotation(
    Placement(transformation(origin = {166, 128}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.StepWithSignal S7_FAULT(nIn = 5, nOut = 1) annotation(
    Placement(transformation(origin = {192, 52}, extent = {{-10, -10}, {10, 10}})));
  // =========================================================================
  // 5. STATEGRAPH TRANSITIONS (With BMS & MCU Conditions)
  // =========================================================================
  Modelica.StateGraph.Transition T_init_standby(condition = not fault_latched and not any_mcu_fault_expr.y) annotation(
    Placement(transformation(origin = {-155, 132}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_standby_eco(condition = K_pos_close and not brake_thresh.y and accel_pedal > 0.05) annotation(
    Placement(transformation(origin = {-78, 132}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_eco_awd(condition = abs(theta) > 0.087 or abs(v_x) < 4.5) annotation(
    Placement(transformation(origin = {-4, 132}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_awd_eco(condition = abs(theta) < 0.05 and abs(v_x) > 9.7) annotation(
    Placement(transformation(origin = {66, 132}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_awd_pivot(condition = not brake_thresh.y and abs(v_x) < 1.0 and abs(steer_angle) > 0.08) annotation(
    Placement(transformation(origin = {67, 102}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_pivot_awd(condition = not brake_thresh.y and accel_pedal > 0.05) annotation(
    Placement(transformation(origin = {131, 132}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_eco_derate(condition = derate_active or T_meas >= 323.15) annotation(
    Placement(transformation(origin = {-4, 98}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_awd_derate(condition = derate_active or T_meas >= 323.15) annotation(
    Placement(transformation(origin = {66, 61}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_derate_awd(condition = not derate_active and T_meas < 321.15) annotation(
    Placement(transformation(origin = {196, 128}, extent = {{-7, -7}, {7, 7}})));
  // Fault transitions -> S7_FAULT
  Modelica.StateGraph.Transition T_flt_standby(condition = any_mcu_fault_expr.y or fault_latched) annotation(
    Placement(transformation(origin = {-78, 100}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_flt_eco(condition = any_mcu_fault_expr.y or fault_latched) annotation(
    Placement(transformation(origin = {-2, 66}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_flt_awd(condition = any_mcu_fault_expr.y or fault_latched) annotation(
    Placement(transformation(origin = {66, 27}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_flt_derate(condition = any_mcu_fault_expr.y or fault_latched) annotation(
    Placement(transformation(origin = {196, 100}, extent = {{-7, -7}, {7, 7}})));
  Modelica.StateGraph.Transition T_flt_reset(condition = not any_mcu_fault_expr.y and not fault_latched) annotation(
    Placement(transformation(origin = {-6, 201}, extent = {{-7, -7}, {7, 7}}, rotation = 180)));
  Modelica.Blocks.Interfaces.RealInput accel_pedal annotation(
    Placement(transformation(origin = {-243, 91}, extent = {{-11, -11}, {11, 11}}), iconTransformation(origin = {-94, 94}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Interfaces.RealInput steer_angle annotation(
    Placement(transformation(origin = {-242, 68}, extent = {{-12, -12}, {12, 12}}), iconTransformation(origin = {-94, 82}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Interfaces.RealInput brake_pedal annotation(
    Placement(transformation(origin = {-241, 45}, extent = {{-13, -13}, {13, 13}}), iconTransformation(origin = {-94, 70}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Interfaces.RealOutput derate_scale annotation(
    Placement(transformation(origin = {240, -126}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {91, -9}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Interfaces.BooleanOutput brake_override_active annotation(
    Placement(transformation(origin = {242, -162}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {91, -29}, extent = {{-7, -7}, {7, 7}})));
  inner Modelica.StateGraph.StateGraphRoot stateGraphRoot annotation(
    Placement(transformation(origin = {234, -296}, extent = {{-10, -10}, {10, 10}})));
  Modelica.StateGraph.Transition T_flt_pivot(condition = any_mcu_fault_expr.y or fault_latched) annotation(
    Placement(transformation(origin = {146, 28}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Logical.GreaterThreshold brake_thresh(threshold = 0.05) annotation(
    Placement(transformation(origin = {-166, 38}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.BooleanExpression any_mcu_fault_expr(y = mcu_fault[1] or mcu_fault[2] or mcu_fault[3] or mcu_fault[4]) annotation(
    Placement(transformation(origin = {-233, -281}, extent = {{-17, -19}, {17, 19}})));
  Modelica.Blocks.Nonlinear.Limiter acc_pedal_limit(uMax = 1, uMin = 0) annotation(
    Placement(transformation(origin = {-204, 92}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Nonlinear.Limiter Brake_pedal_limit(uMax = 1, uMin = 0) annotation(
    Placement(transformation(origin = {-204, 38}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Nonlinear.Limiter Steer_limit(uMax = 1.5708, uMin = -1.5708) annotation(
    Placement(transformation(origin = {-204, 68}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Tables.CombiTable2Ds torque_map(tableOnFile = false, table = [0.0, 0.0, 0.25, 0.50, 0.75, 1.00; 0.0, 0.0, 70.2, 140.4, 210.5, 280.7; 5.0, 0.0, 65.0, 130.0, 195.0, 260.0; 10.0, 0.0, 50.0, 100.0, 150.0, 200.0; 15.0, 0.0, 35.0, 70.0, 105.0, 140.0; 19.44, 0.0, 0.0, 0.0, 0.0, 0.0], smoothness = Modelica.Blocks.Types.Smoothness.ContinuousDerivative, extrapolation = Modelica.Blocks.Types.Extrapolation.LastTwoPoints) annotation(
    Placement(transformation(origin = {-138, -16}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain k_steer(k = 0.8) annotation(
    Placement(transformation(origin = {-164, 68}, extent = {{-8, -8}, {8, 8}})));
  Modelica.Blocks.Continuous.LimPID pid_r(controllerType = Modelica.Blocks.Types.SimpleController.PI, k = 60, Ti = 0.4, yMax = 140, yMin = -140) annotation(
    Placement(transformation(origin = {-88, -16}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.RealExpression derate_expr(y = if S6_DERATE.active then 0.5 else 1.0) annotation(
    Placement(transformation(origin = {241, -8}, extent = {{-13, -12}, {13, 12}})));
  Modelica.Blocks.Sources.IntegerExpression state_id_expr(y = if S0_INIT.active then 0 elseif S1_STANDBY.active then 1
   elseif S2_ECO_2WD.active then 2
   elseif S3_AWD_TRQ.active then 3
   elseif S4_PIVOT.active then 4
   elseif S6_DERATE.active then 6
   elseif S7_FAULT.active then 7 else 0) annotation(
    Placement(transformation(origin = {236, 206}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.IntegerExpression en_FL(y = if S2_ECO_2WD.active then 2 elseif (S3_AWD_TRQ.active or S4_PIVOT.active or S6_DERATE.active) then 1 else 0) annotation(
    Placement(transformation(origin = {250, 166}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.RealExpression ilim_FL(y = if S2_ECO_2WD.active then 0.0 elseif (S3_AWD_TRQ.active or S4_PIVOT.active or S6_DERATE.active) then 0.25*I_BMS_dis_lim else 0.0) annotation(
    Placement(transformation(origin = {250, 142}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.RealExpression T_tot_expr(y = if brake_thresh.y then k_brake.y else (if (S2_ECO_2WD.active or S3_AWD_TRQ.active or S6_DERATE.active) then torque_map.y*derate_expr.y else 0.0)) annotation(
    Placement(transformation(origin = {-138, -82}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.RealExpression dT_yaw_expr(y = if brake_thresh.y then 0.0 elseif (S2_ECO_2WD.active or S3_AWD_TRQ.active or S4_PIVOT.active or S6_DERATE.active) then pid_r.y*derate_expr.y else 0.0) annotation(
    Placement(transformation(origin = {240, -68}, extent = {{-10, -10}, {10, 10}})));
  Real T_front "Front axle torque [Nm]";
  Real T_rear "Rear axle torque [Nm]";
  Real T_raw[4] "Pre-clamped corner torques [FL, FR, RL, RR] [Nm]";
  Modelica.StateGraph.Transition T_eco_pivot(condition = not brake_thresh.y and abs(v_x) < 1.0 and abs(steer_angle) > 0.08)  annotation(
    Placement(transformation(origin = {10, 24}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain k_brake(k = -120)  annotation(
    Placement(transformation(origin = {-138, -54}, extent = {{-8, -8}, {8, 8}})));
equation
  connect(S0_INIT.outPort[1], T_init_standby.inPort) annotation(
    Line(points = {{-182, 132}, {-158, 132}}));
  connect(T_init_standby.outPort, S1_STANDBY.inPort[1]) annotation(
    Line(points = {{-154, 132}, {-124, 132}}));
  connect(S1_STANDBY.outPort[1], T_standby_eco.inPort) annotation(
    Line(points = {{-104, 132}, {-81, 132}}));
  connect(T_standby_eco.outPort, S2_ECO_2WD.inPort[1]) annotation(
    Line(points = {{-76, 132}, {-53, 132}}));
  connect(S2_ECO_2WD.outPort[1], T_eco_awd.inPort) annotation(
    Line(points = {{-32, 132}, {-6, 132}}));
  connect(T_eco_awd.outPort, S3_AWD_TRQ.inPort[1]) annotation(
    Line(points = {{-2, 132}, {21, 132}}));
  connect(S3_AWD_TRQ.outPort[1], T_awd_eco.inPort) annotation(
    Line(points = {{42, 132}, {64, 132}}));
  connect(T_awd_eco.outPort, S2_ECO_2WD.inPort[2]) annotation(
    Line(points = {{68, 132}, {78, 132}, {78, 178}, {-64, 178}, {-64, 132}, {-52, 132}}));
  connect(S3_AWD_TRQ.outPort[2], T_awd_pivot.inPort) annotation(
    Line(points = {{42, 132}, {48, 132}, {48, 102}, {64, 102}}));
  connect(T_awd_pivot.outPort, S4_PIVOT.inPort[1]) annotation(
    Line(points = {{68, 102}, {82, 102}, {82, 132}, {90, 132}}));
  connect(S4_PIVOT.outPort[1], T_pivot_awd.inPort) annotation(
    Line(points = {{110, 132}, {128, 132}}));
  connect(T_pivot_awd.outPort, S3_AWD_TRQ.inPort[2]) annotation(
    Line(points = {{132, 132}, {146, 132}, {146, 164}, {10, 164}, {10, 132}, {22, 132}}));
  connect(S2_ECO_2WD.outPort[2], T_eco_derate.inPort) annotation(
    Line(points = {{-32, 132}, {-24, 132}, {-24, 98}, {-6, 98}}));
  connect(T_eco_derate.outPort, S6_DERATE.inPort[1]) annotation(
    Line(points = {{-2, 98}, {30, 98}, {30, 80}, {146, 80}, {146, 128}, {156, 128}}));
  connect(S3_AWD_TRQ.outPort[3], T_awd_derate.inPort) annotation(
    Line(points = {{42, 132}, {48, 132}, {48, 61}, {63, 61}}));
  connect(T_awd_derate.outPort, S6_DERATE.inPort[2]) annotation(
    Line(points = {{68, 62}, {146, 62}, {146, 128}, {156, 128}}));
  connect(S6_DERATE.outPort[1], T_derate_awd.inPort) annotation(
    Line(points = {{176, 128}, {194, 128}}));
  connect(T_derate_awd.outPort, S3_AWD_TRQ.inPort[3]) annotation(
    Line(points = {{198, 128}, {220, 128}, {220, 172}, {10, 172}, {10, 132}, {22, 132}}));
  connect(S1_STANDBY.outPort[2], T_flt_standby.inPort) annotation(
    Line(points = {{-104, 132}, {-96, 132}, {-96, 100}, {-80, 100}}));
  connect(T_flt_standby.outPort, S7_FAULT.inPort[1]) annotation(
    Line(points = {{-76, 100}, {-34, 100}, {-34, 42}, {128, 42}, {128, 52}, {181, 52}}));
  connect(S2_ECO_2WD.outPort[3], T_flt_eco.inPort) annotation(
    Line(points = {{-32, 132}, {-24, 132}, {-24, 66}, {-4, 66}}));
  connect(T_flt_eco.outPort, S7_FAULT.inPort[2]) annotation(
    Line(points = {{0, 66}, {30, 66}, {30, 42}, {128, 42}, {128, 52}, {182, 52}}));
  connect(S3_AWD_TRQ.outPort[4], T_flt_awd.inPort) annotation(
    Line(points = {{42, 132}, {48, 132}, {48, 27}, {63, 27}}));
  connect(T_flt_awd.outPort, S7_FAULT.inPort[3]) annotation(
    Line(points = {{68, 28}, {128, 28}, {128, 52}, {182, 52}}));
  connect(S6_DERATE.outPort[2], T_flt_derate.inPort) annotation(
    Line(points = {{176, 128}, {180, 128}, {180, 100}, {194, 100}}));
  connect(T_flt_derate.outPort, S7_FAULT.inPort[4]) annotation(
    Line(points = {{198, 100}, {214, 100}, {214, 76}, {164, 76}, {164, 52}, {182, 52}}));
  connect(S7_FAULT.outPort[1], T_flt_reset.inPort) annotation(
    Line(points = {{202, 52}, {222, 52}, {222, 201}, {-3, 201}}));
  connect(T_flt_reset.outPort, S0_INIT.inPort[1]) annotation(
    Line(points = {{-7, 201}, {-228, 201}, {-228, 132}, {-202, 132}}));
  connect(S4_PIVOT.outPort[2], T_flt_pivot.inPort) annotation(
    Line(points = {{110, 132}, {132, 132}, {132, 28}, {142, 28}}));
  connect(T_flt_pivot.outPort, S7_FAULT.inPort[5]) annotation(
    Line(points = {{148, 28}, {170, 28}, {170, 52}, {182, 52}}));
  connect(brake_thresh.y, brake_override_active) annotation(
    Line(points = {{-155, 38}, {-128, 38}, {-128, 110}, {-248, 110}, {-248, 232}, {294, 232}, {294, -216}, {190, -216}, {190, -162}, {242, -162}}, color = {255, 0, 255}));
  connect(brake_pedal, Brake_pedal_limit.u) annotation(
    Line(points = {{-240, 46}, {-229, 46}, {-229, 38}, {-216, 38}}, color = {0, 0, 127}));
  connect(Brake_pedal_limit.y, brake_thresh.u) annotation(
    Line(points = {{-193, 38}, {-178, 38}}, color = {0, 0, 127}));
  connect(steer_angle, Steer_limit.u) annotation(
    Line(points = {{-242, 68}, {-216, 68}}, color = {0, 0, 127}));
  connect(accel_pedal, acc_pedal_limit.u) annotation(
    Line(points = {{-242, 92}, {-216, 92}}, color = {0, 0, 127}));
  connect(v_x, torque_map.u1) annotation(
    Line(points = {{-240, 20}, {-166, 20}, {-166, -10}, {-150, -10}}, color = {0, 0, 127}));
  connect(acc_pedal_limit.y, torque_map.u2) annotation(
    Line(points = {{-192, 92}, {-140, 92}, {-140, 12}, {-184, 12}, {-184, -22}, {-150, -22}}, color = {0, 0, 127}));
  connect(Steer_limit.y, k_steer.u) annotation(
    Line(points = {{-192, 68}, {-174, 68}}, color = {0, 0, 127}));
  connect(k_steer.y, pid_r.u_s) annotation(
    Line(points = {{-156, 68}, {-110, 68}, {-110, -16}, {-100, -16}}, color = {0, 0, 127}));
  connect(r, pid_r.u_m) annotation(
    Line(points = {{-240, -10}, {-190, -10}, {-190, -40}, {-88, -40}, {-88, -28}}, color = {0, 0, 127}));
  hv_enable_req = not S7_FAULT.active;
// =========================================================================
// 1. AXLE SPLIT, MCU ENABLE & BMS CURRENT BUDGET (Reads Diagram Blocks)
// =========================================================================
  if S2_ECO_2WD.active then
// Rear PMSMs active, Front IMs freewheel
    T_front = 0.0;
    T_rear = T_tot_expr.y;
    mcu_enable_cmd = {2, 2, 1, 1};
    mcu_dc_curr_lim = {0.0, 0.0, 0.5*I_BMS_dis_lim, 0.5*I_BMS_dis_lim};
  elseif S3_AWD_TRQ.active or S6_DERATE.active then
// 50/50 AWD split
    T_front = 0.5*T_tot_expr.y;
    T_rear = 0.5*T_tot_expr.y;
    mcu_enable_cmd = {1, 1, 1, 1};
    mcu_dc_curr_lim = {0.25*I_BMS_dis_lim, 0.25*I_BMS_dis_lim, 0.25*I_BMS_dis_lim, 0.25*I_BMS_dis_lim};
  elseif S4_PIVOT.active then
// Pure yaw neutral pivot turn
    T_front = 0.0;
    T_rear = 0.0;
    mcu_enable_cmd = {1, 1, 1, 1};
    mcu_dc_curr_lim = {0.25*I_BMS_dis_lim, 0.25*I_BMS_dis_lim, 0.25*I_BMS_dis_lim, 0.25*I_BMS_dis_lim};
  else
// S0_INIT, S1_STANDBY, S7_FAULT: Safe zero-torque output
    T_front = 0.0;
    T_rear = 0.0;
    mcu_enable_cmd = {0, 0, 0, 0};
    mcu_dc_curr_lim = {0.0, 0.0, 0.0, 0.0};
  end if;
// =========================================================================
// 2. SKID-STEER 4-CORNER MIXER
// =========================================================================
  T_raw[1] = 0.5*T_front - 0.5*dT_yaw_expr.y;
// FL
  T_raw[2] = 0.5*T_front + 0.5*dT_yaw_expr.y;
// FR
  T_raw[3] = 0.5*T_rear - 0.5*dT_yaw_expr.y;
// RL
  T_raw[4] = 0.5*T_rear + 0.5*dT_yaw_expr.y;
// RR
// =========================================================================
// 3. PER-CORNER ENABLE & MCU TORQUE CLAMP
// =========================================================================
  for i in 1:4 loop
    mcu_trq_cmd[i] = if mcu_enable_cmd[i] == 1 then max(-mcu_trq_avail_max[i], min(mcu_trq_avail_max[i], T_raw[i])) else 0.0;
  end for;
// Assign derate_scale (or connect derate_expr.y -> derate_scale)
  derate_scale = if S6_DERATE.active then 0.5 else 1.0;
// Assign state_id (or connect state_id_expr.y -> state_id)
  state_id = if S0_INIT.active then 0 elseif S1_STANDBY.active then 1
   elseif S2_ECO_2WD.active then 2
   elseif S3_AWD_TRQ.active then 3
   elseif S4_PIVOT.active then 4
   elseif S6_DERATE.active then 6
   elseif S7_FAULT.active then 7 else 0;
  connect(S2_ECO_2WD.outPort[4], T_eco_pivot.inPort) annotation(
    Line(points = {{-32, 132}, {-24, 132}, {-24, 24}, {6, 24}}));
  connect(T_eco_pivot.outPort, S4_PIVOT.inPort[2]) annotation(
    Line(points = {{12, 24}, {82, 24}, {82, 132}, {90, 132}}));
  connect(Brake_pedal_limit.y, k_brake.u) annotation(
    Line(points = {{-192, 38}, {-184, 38}, {-184, -54}, {-148, -54}}, color = {0, 0, 127}));
  annotation(
    Diagram(coordinateSystem(extent = {{-260, 240}, {300, -320}})),
    version = "",
    uses(Modelica(version = "4.0.0")),
    Icon(coordinateSystem(extent = {{-100, 100}, {100, -80}})));

end VCU_ControllerAndState;
