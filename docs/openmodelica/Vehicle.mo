model Vehicle
  Modelica.Blocks.Interfaces.RealInput theta annotation(
    Placement(transformation(origin = {-247, -1}, extent = {{-13, -13}, {13, 13}}), iconTransformation(origin = {-70, 0}, extent = {{-20, -20}, {20, 20}})));
  Modelica.Blocks.Interfaces.RealInput c_rr annotation(
    Placement(transformation(origin = {-237, -61}, extent = {{-13, -13}, {13, 13}}), iconTransformation(origin = {-66, -64}, extent = {{-20, -20}, {20, 20}})));
  Modelica.Blocks.Interfaces.RealOutput v_x annotation(
    Placement(transformation(origin = {190, 88}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, 38}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealOutput r annotation(
    Placement(transformation(origin = {190, 72}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, 12}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealOutput psi annotation(
    Placement(transformation(origin = {190, 52}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, -16}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealOutput P_elec_tot annotation(
    Placement(transformation(origin = {-70, 266}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, -42}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add(k1 = 1, k2 = 1)  annotation(
    Placement(transformation(origin = {-186, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain_L(k = 36.617)  annotation(
    Placement(transformation(origin = {-154, 54}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add1(k1 = 1, k2 = 1)  annotation(
    Placement(transformation(origin = {-184, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain_R(k = 36.617)  annotation(
    Placement(transformation(origin = {-152, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Sin sin annotation(
    Placement(transformation(origin = {-199, -7}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Math.Cos cos annotation(
    Placement(transformation(origin = {-205, -35}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Math.Add add_Fdrive annotation(
    Placement(transformation(origin = {-116, 38}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain_Fgrade(k = 9810)  annotation(
    Placement(transformation(origin = {-167, -11}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Math.Product prod_roll_1 annotation(
    Placement(transformation(origin = {-163, -57}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Math.Product prod_roll_2 annotation(
    Placement(transformation(origin = {-103, -49}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Math.Gain gain_Froll(k = 9810)  annotation(
    Placement(transformation(origin = {-192, -70}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Nonlinear.Limiter gain_vx_scale_tanh_dir(uMax = 1, uMin = -1)  annotation(
    Placement(transformation(origin = {-144, -34}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.Gain gain(k = 10)  annotation(
    Placement(transformation(origin = {-171, -35}, extent = {{-5, -5}, {5, 5}})));
  Modelica.Blocks.Math.Abs abs_vx annotation(
    Placement(transformation(origin = {-89, -71}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Math.Product prod_aero annotation(
    Placement(transformation(origin = {-37, -61}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Math.Gain gain_Faero(k = 0.8085)  annotation(
    Placement(transformation(origin = {-12, -52}, extent = {{-4, -4}, {4, 4}})));
  Modelica.Blocks.Math.Add3 add_Fresist annotation(
    Placement(transformation(origin = {-58, -16}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Feedback fb_Fnet annotation(
    Placement(transformation(origin = {-60, 22}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain_inv_mass(k = 1/1000)  annotation(
    Placement(transformation(origin = {-28, 22}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Continuous.Integrator int_vx(y_start = 0, initType = Modelica.Blocks.Types.Init.InitialState)  annotation(
    Placement(transformation(origin = {-21, 61}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Math.Feedback fb_Fdiff annotation(
    Placement(transformation(origin = {6, 12}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain_Myaw(k = 1.50/2)  annotation(
    Placement(transformation(origin = {30, 12}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.Gain gain_r_scale(k = 1/0.05)  annotation(
    Placement(transformation(origin = {30, -32}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.Tanh tanh_r annotation(
    Placement(transformation(origin = {52, -32}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.Gain gain_Mscrub(k = 0.6*1000*9.81*(1.5/4))  annotation(
    Placement(transformation(origin = {76, -32}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.Gain gain_Mdamp(k = 450)  annotation(
    Placement(transformation(origin = {36, -64}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.Add add_Mresist annotation(
    Placement(transformation(origin = {77, -63}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Math.Feedback fb_Mnet annotation(
    Placement(transformation(origin = {33, 49}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Math.Gain gain_inv_Izz(k = 1/1200)  annotation(
    Placement(transformation(origin = {64, 50}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Continuous.Integrator int_r(initType = Modelica.Blocks.Types.Init.InitialState, y_start = 0)  annotation(
    Placement(transformation(origin = {68, 20}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Continuous.Integrator int_psi annotation(
    Placement(transformation(origin = {92, 0}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.Cos cos_psi annotation(
    Placement(transformation(origin = {-122, 96}, extent = {{-8, -8}, {8, 8}})));
  Modelica.Blocks.Math.Sin sin_psi annotation(
    Placement(transformation(origin = {-122, 122}, extent = {{-8, -8}, {8, 8}})));
  Modelica.Blocks.Math.Product product annotation(
    Placement(transformation(origin = {-86, 156}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Product product1 annotation(
    Placement(transformation(origin = {-86, 116}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Continuous.Integrator int_X(initType = Modelica.Blocks.Types.Init.InitialState, y_start = 0)  annotation(
    Placement(transformation(origin = {-38, 160}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Continuous.Integrator int_Y(initType = Modelica.Blocks.Types.Init.InitialState, y_start = 0)  annotation(
    Placement(transformation(origin = {-50, 126}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain_Br(k = 0.75)  annotation(
    Placement(transformation(origin = {-11, 137}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Math.Feedback fb_vL annotation(
    Placement(transformation(origin = {20, 152}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add_vR annotation(
    Placement(transformation(origin = {24, 118}, extent = {{-8, -8}, {8, 8}})));
  Modelica.Blocks.Math.Gain gain_rpm_L(k = 16*60/(2*3.14159265*0.402))  annotation(
    Placement(transformation(origin = {56, 164}, extent = {{-6, -6}, {6, 6}})));
  Modelica.Blocks.Math.Gain gain_rpm_R(k = 16*60/(2*3.14159265*0.402))  annotation(
    Placement(transformation(origin = {57, 139}, extent = {{-7, -7}, {7, 7}})));
  Modelica.Blocks.Interfaces.RealOutput X annotation(
    Placement(transformation(origin = {184, 184}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, 64}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealOutput Y annotation(
    Placement(transformation(origin = {188, 156}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {84, 86}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealVectorOutput omega_m_FL_m_FR_m_RL_m_RR[4] annotation(
    Placement(transformation(origin = {194, 24}, extent = {{-20, -20}, {20, 20}}), iconTransformation(origin = {78, -78}, extent = {{-20, -20}, {20, 20}})));
  Modelica.Blocks.Math.Product product2[4] annotation(
    Placement(transformation(origin = {-266, 148}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealVectorInput T_FL_FR_RL_RR[4] annotation(
    Placement(transformation(origin = {-256, 46}, extent = {{-20, -20}, {20, 20}}), iconTransformation(origin = {-72, 60}, extent = {{-20, -20}, {20, 20}})));
  Modelica.Blocks.Nonlinear.Limiter limiter[4](each uMin = 0, each uMax = 1e6)  annotation(
    Placement(transformation(origin = {-226, 148}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add_PF(k1 = 1, k2 = 1)  annotation(
    Placement(transformation(origin = {-170, 168}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add_PR(k1 = 1, k2 = 1)  annotation(
    Placement(transformation(origin = {-174, 124}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add_Ptot annotation(
    Placement(transformation(origin = {-208, 260}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Gain gain_Pelec(k = 0.1232)  annotation(
    Placement(transformation(origin = {-120, 266}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(add.y, gain_L.u) annotation(
    Line(points = {{-174, 54}, {-166, 54}}, color = {0, 0, 127}));
  connect(add1.y, gain_R.u) annotation(
    Line(points = {{-172, 20}, {-164, 20}}, color = {0, 0, 127}));
  connect(theta, sin.u) annotation(
    Line(points = {{-247, -1}, {-224, -1}, {-224, -7}, {-207, -7}}, color = {0, 0, 127}));
  connect(gain_R.y, add_Fdrive.u2) annotation(
    Line(points = {{-140, 20}, {-138, 20}, {-138, 32}, {-128, 32}}, color = {0, 0, 127}));
  connect(gain_L.y, add_Fdrive.u1) annotation(
    Line(points = {{-142, 54}, {-138, 54}, {-138, 44}, {-128, 44}}, color = {0, 0, 127}));
  connect(sin.y, gain_Fgrade.u) annotation(
    Line(points = {{-192, -6}, {-185, -6}, {-185, -11}, {-175, -11}}, color = {0, 0, 127}));
  connect(theta, cos.u) annotation(
    Line(points = {{-247, -1}, {-218, -1}, {-218, -35}, {-213, -35}}, color = {0, 0, 127}));
  connect(cos.y, prod_roll_1.u1) annotation(
    Line(points = {{-197, -35}, {-192, -35}, {-192, -54}, {-169, -54}}, color = {0, 0, 127}));
  connect(c_rr, gain_Froll.u) annotation(
    Line(points = {{-237, -61}, {-213, -61}, {-213, -70}, {-200, -70}}, color = {0, 0, 127}));
  connect(gain_Froll.y, prod_roll_1.u2) annotation(
    Line(points = {{-186, -70}, {-182, -70}, {-182, -60}, {-169, -60}}, color = {0, 0, 127}));
  connect(prod_roll_1.y, prod_roll_2.u2) annotation(
    Line(points = {{-157.5, -57}, {-152, -57}, {-152, -52}, {-109, -52}}, color = {0, 0, 127}));
  connect(v_x, abs_vx.u) annotation(
    Line(points = {{190, 88}, {226, 88}, {226, -86}, {-110, -86}, {-110, -71}, {-97, -71}}, color = {0, 0, 127}));
  connect(abs_vx.y, prod_aero.u1) annotation(
    Line(points = {{-82, -70}, {-56, -70}, {-56, -57}, {-45, -57}}, color = {0, 0, 127}));
  connect(v_x, prod_aero.u2) annotation(
    Line(points = {{190, 88}, {230, 88}, {230, -90}, {-52, -90}, {-52, -65}, {-45, -65}}, color = {0, 0, 127}));
  connect(prod_aero.y, gain_Faero.u) annotation(
    Line(points = {{-29, -61}, {-22, -61}, {-22, -52}, {-17, -52}}, color = {0, 0, 127}));
  connect(gain_Faero.y, add_Fresist.u3) annotation(
    Line(points = {{-8, -52}, {2, -52}, {2, -36}, {-102, -36}, {-102, -24}, {-70, -24}}, color = {0, 0, 127}));
  connect(prod_roll_2.y, add_Fresist.u2) annotation(
    Line(points = {{-98, -48}, {-94, -48}, {-94, -16}, {-70, -16}}, color = {0, 0, 127}));
  connect(gain_Fgrade.y, add_Fresist.u1) annotation(
    Line(points = {{-160, -10}, {-78, -10}, {-78, -8}, {-70, -8}}, color = {0, 0, 127}));
  connect(add_Fdrive.y, fb_Fnet.u1) annotation(
    Line(points = {{-104, 38}, {-94, 38}, {-94, 22}, {-68, 22}}, color = {0, 0, 127}));
  connect(add_Fresist.y, fb_Fnet.u2) annotation(
    Line(points = {{-46, -16}, {-38, -16}, {-38, 4}, {-60, 4}, {-60, 14}}, color = {0, 0, 127}));
  connect(fb_Fnet.y, gain_inv_mass.u) annotation(
    Line(points = {{-50, 22}, {-36, 22}}, color = {0, 0, 127}));
  connect(gain_inv_mass.y, int_vx.u) annotation(
    Line(points = {{-22, 22}, {-14, 22}, {-14, 38}, {-56, 38}, {-56, 61}, {-29, 61}}, color = {0, 0, 127}));
  connect(int_vx.y, v_x) annotation(
    Line(points = {{-14, 62}, {54, 62}, {54, 88}, {190, 88}}, color = {0, 0, 127}));
  connect(gain_L.y, fb_Fdiff.u2) annotation(
    Line(points = {{-142, 54}, {-84, 54}, {-84, 12}, {-2, 12}}, color = {0, 0, 127}));
  connect(gain_R.y, fb_Fdiff.u1) annotation(
    Line(points = {{-140, 20}, {-110, 20}, {-110, -32}, {6, -32}, {6, 4}}, color = {0, 0, 127}));
  connect(fb_Fdiff.y, gain_Myaw.u) annotation(
    Line(points = {{16, 12}, {22, 12}}, color = {0, 0, 127}));
  connect(gain_r_scale.y, tanh_r.u) annotation(
    Line(points = {{36, -32}, {44, -32}}, color = {0, 0, 127}));
  connect(tanh_r.y, gain_Mscrub.u) annotation(
    Line(points = {{58, -32}, {68, -32}}, color = {0, 0, 127}));
  connect(gain_Mscrub.y, add_Mresist.u1) annotation(
    Line(points = {{82, -32}, {94, -32}, {94, -46}, {50, -46}, {50, -59}, {69, -59}}, color = {0, 0, 127}));
  connect(gain_Mdamp.y, add_Mresist.u2) annotation(
    Line(points = {{42, -64}, {52, -64}, {52, -67}, {69, -67}}, color = {0, 0, 127}));
  connect(gain_Myaw.y, fb_Mnet.u1) annotation(
    Line(points = {{36, 12}, {40, 12}, {40, 32}, {-4, 32}, {-4, 49}, {27, 49}}, color = {0, 0, 127}));
  connect(add_Mresist.y, fb_Mnet.u2) annotation(
    Line(points = {{84, -62}, {96, -62}, {96, -78}, {14, -78}, {14, -4}, {48, -4}, {48, 36}, {33, 36}, {33, 43}}, color = {0, 0, 127}));
  connect(gain_inv_Izz.u, fb_Mnet.y) annotation(
    Line(points = {{57, 50}, {48, 50}, {48, 46}, {39, 46}, {39, 49}}, color = {0, 0, 127}));
  connect(gain_inv_Izz.y, int_r.u) annotation(
    Line(points = {{70, 50}, {80, 50}, {80, 32}, {54, 32}, {54, 20}, {60, 20}}, color = {0, 0, 127}));
  connect(int_r.y, r) annotation(
    Line(points = {{74, 20}, {98, 20}, {98, 72}, {190, 72}}, color = {0, 0, 127}));
  connect(int_r.y, gain_r_scale.u) annotation(
    Line(points = {{74, 20}, {158, 20}, {158, -104}, {10, -104}, {10, -32}, {22, -32}}, color = {0, 0, 127}));
  connect(int_r.y, gain_Mdamp.u) annotation(
    Line(points = {{74, 20}, {142, 20}, {142, -98}, {22, -98}, {22, -64}, {28, -64}}, color = {0, 0, 127}));
  connect(int_r.y, int_psi.u) annotation(
    Line(points = {{74, 20}, {78, 20}, {78, 0}, {84, 0}}, color = {0, 0, 127}));
  connect(int_psi.y, psi) annotation(
    Line(points = {{98, 0}, {114, 0}, {114, 52}, {190, 52}}, color = {0, 0, 127}));
  connect(int_psi.y, cos_psi.u) annotation(
    Line(points = {{98, 0}, {108, 0}, {108, 72}, {-140, 72}, {-140, 96}, {-132, 96}}, color = {0, 0, 127}));
  connect(int_psi.y, sin_psi.u) annotation(
    Line(points = {{98, 0}, {118, 0}, {118, 78}, {-192, 78}, {-192, 122}, {-132, 122}}, color = {0, 0, 127}));
  connect(cos_psi.y, product.u1) annotation(
    Line(points = {{-114, 96}, {-108, 96}, {-108, 162}, {-98, 162}}, color = {0, 0, 127}));
  connect(sin_psi.y, product1.u1) annotation(
    Line(points = {{-114, 122}, {-98, 122}}, color = {0, 0, 127}));
  connect(v_x, product1.u2) annotation(
    Line(points = {{190, 88}, {212, 88}, {212, 106}, {14, 106}, {14, 84}, {-106, 84}, {-106, 110}, {-98, 110}}, color = {0, 0, 127}));
  connect(v_x, product.u2) annotation(
    Line(points = {{190, 88}, {216, 88}, {216, 110}, {36, 110}, {36, 94}, {-104, 94}, {-104, 150}, {-98, 150}}, color = {0, 0, 127}));
  connect(product.y, int_X.u) annotation(
    Line(points = {{-74, 156}, {-66, 156}, {-66, 160}, {-50, 160}}, color = {0, 0, 127}));
  connect(product1.y, int_Y.u) annotation(
    Line(points = {{-74, 116}, {-70, 116}, {-70, 126}, {-62, 126}}, color = {0, 0, 127}));
  connect(int_r.y, gain_Br.u) annotation(
    Line(points = {{74, 20}, {94, 20}, {94, 108}, {-32, 108}, {-32, 137}, {-19, 137}}, color = {0, 0, 127}));
  connect(v_x, fb_vL.u1) annotation(
    Line(points = {{190, 88}, {222, 88}, {222, 174}, {-16, 174}, {-16, 152}, {12, 152}}, color = {0, 0, 127}));
  connect(gain_Br.y, fb_vL.u2) annotation(
    Line(points = {{-4, 138}, {20, 138}, {20, 144}}, color = {0, 0, 127}));
  connect(v_x, add_vR.u1) annotation(
    Line(points = {{190, 88}, {220, 88}, {220, 114}, {48, 114}, {48, 90}, {-26, 90}, {-26, 123}, {14, 123}}, color = {0, 0, 127}));
  connect(gain_Br.y, add_vR.u2) annotation(
    Line(points = {{-4, 138}, {2, 138}, {2, 113}, {14, 113}}, color = {0, 0, 127}));
  connect(fb_vL.y, gain_rpm_L.u) annotation(
    Line(points = {{30, 152}, {38, 152}, {38, 164}, {48, 164}}, color = {0, 0, 127}));
  connect(add_vR.y, gain_rpm_R.u) annotation(
    Line(points = {{32, 118}, {38, 118}, {38, 140}, {48, 140}}, color = {0, 0, 127}));
  connect(int_X.y, X) annotation(
    Line(points = {{-26, 160}, {-22, 160}, {-22, 184}, {184, 184}}, color = {0, 0, 127}));
  connect(int_Y.y, Y) annotation(
    Line(points = {{-38, 126}, {-24, 126}, {-24, 198}, {154, 198}, {154, 156}, {188, 156}}, color = {0, 0, 127}));
  connect(gain_rpm_L.y, omega_m_FL_m_FR_m_RL_m_RR[1]) annotation(
    Line(points = {{62, 164}, {164, 164}, {164, 24}, {194, 24}}, color = {0, 0, 127}));
  connect(gain_rpm_R.y, omega_m_FL_m_FR_m_RL_m_RR[2]) annotation(
    Line(points = {{64, 140}, {162, 140}, {162, 24}, {194, 24}}, color = {0, 0, 127}));
  connect(gain_rpm_L.y, omega_m_FL_m_FR_m_RL_m_RR[3]);
  connect(gain_rpm_R.y, omega_m_FL_m_FR_m_RL_m_RR[4]);
  connect(T_FL_FR_RL_RR[1], add.u1) annotation(
    Line(points = {{-256, 46}, {-216, 46}, {-216, 60}, {-198, 60}}, color = {0, 0, 127}));
  connect(T_FL_FR_RL_RR[3], add.u2) annotation(
    Line(points = {{-256, 46}, {-198, 46}, {-198, 48}}, color = {0, 0, 127}));
  connect(T_FL_FR_RL_RR[2], add1.u1) annotation(
    Line(points = {{-256, 46}, {-222, 46}, {-222, 26}, {-196, 26}}, color = {0, 0, 127}));
  connect(T_FL_FR_RL_RR[4], add1.u2) annotation(
    Line(points = {{-256, 46}, {-232, 46}, {-232, 14}, {-196, 14}}, color = {0, 0, 127}));
  connect(T_FL_FR_RL_RR, product2.u1) annotation(
    Line(points = {{-256, 46}, {-230, 46}, {-230, 102}, {-332, 102}, {-332, 154}, {-278, 154}}, color = {0, 0, 127}));
  connect(omega_m_FL_m_FR_m_RL_m_RR, product2.u2) annotation(
    Line(points = {{194, 24}, {258, 24}, {258, 200}, {-304, 200}, {-304, 142}, {-278, 142}}, color = {0, 0, 127}));
  connect(product2.y, limiter.u) annotation(
    Line(points = {{-254, 148}, {-238, 148}}, color = {0, 0, 127}));
  connect(limiter[1].y, add_PF.u1) annotation(
    Line(points = {{-214, 148}, {-210, 148}, {-210, 174}, {-182, 174}}, color = {0, 0, 127}));
  connect(limiter[2].y, add_PF.u2) annotation(
    Line(points = {{-214, 148}, {-196, 148}, {-196, 162}, {-182, 162}}, color = {0, 0, 127}));
  connect(limiter[3].y, add_PR.u1) annotation(
    Line(points = {{-214, 148}, {-204, 148}, {-204, 130}, {-186, 130}}, color = {0, 0, 127}));
  connect(limiter[4].y, add_PR.u2) annotation(
    Line(points = {{-214, 148}, {-208, 148}, {-208, 118}, {-186, 118}}, color = {0, 0, 127}));
  connect(add_PF.y, add_Ptot.u1) annotation(
    Line(points = {{-158, 168}, {-152, 168}, {-152, 218}, {-276, 218}, {-276, 266}, {-220, 266}}, color = {0, 0, 127}));
  connect(add_PR.y, add_Ptot.u2) annotation(
    Line(points = {{-162, 124}, {-144, 124}, {-144, 210}, {-266, 210}, {-266, 254}, {-220, 254}}, color = {0, 0, 127}));
  connect(add_Ptot.y, gain_Pelec.u) annotation(
    Line(points = {{-196, 260}, {-160, 260}, {-160, 266}, {-132, 266}}, color = {0, 0, 127}));
  connect(gain_Pelec.y, P_elec_tot) annotation(
    Line(points = {{-108, 266}, {-70, 266}}, color = {0, 0, 127}));
  connect(gain_vx_scale_tanh_dir.y, prod_roll_2.u1) annotation(
    Line(points = {{-138, -34}, {-128, -34}, {-128, -46}, {-108, -46}}, color = {0, 0, 127}));
  connect(gain.y, gain_vx_scale_tanh_dir.u) annotation(
    Line(points = {{-165.5, -35}, {-160, -35}, {-160, -34}, {-152, -34}}, color = {0, 0, 127}));
  connect(v_x, gain.u) annotation(
    Line(points = {{190, 88}, {240, 88}, {240, -112}, {-184, -112}, {-184, -35}, {-177, -35}}, color = {0, 0, 127}));
  annotation(
    uses(Modelica(version = "4.0.0")),
  Diagram(coordinateSystem(extent = {{-340, 280}, {260, -120}})),
  version = "");
end Vehicle;
