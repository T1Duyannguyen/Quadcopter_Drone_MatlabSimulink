%% CHƯƠNG 6: FULL AUTOPILOT DESIGN (SUCCESSIVE LOOP CLOSURE)
clear; clc; close all;
s = tf('s');

% --- THÔNG SỐ VẬT LÝ (Móng nhà) ---
Va = 15; % Vận tốc bay (m/s)
g = 9.81;

% --- 1. THIẾT KẾ VÒNG TRONG (ROLL LOOP - CHƯƠNG 5) ---
% Giả sử đã tối ưu Nyquist cho vòng này
wn_roll = 10; zeta_roll = 0.707;
T_roll = (wn_roll^2)/(s^2 + 2*zeta_roll*wn_roll*s + wn_roll^2); 

% --- 2. THIẾT KẾ VÒNG NGOÀI (COURSE LOOP - CHƯƠNG 6 UPDATE) ---
% Đây là công thức cầu nối: Quẹo nhờ nghiêng
% G_course = (g/Va) * (1/s) * T_roll
G_course = (g/Va) * (1/s) * T_roll;

% Bộ điều khiển Course (Chỉ cần PI vì vòng trong đã có D)
wn_course = wn_roll / 10; % Quy tắc Master: Vòng ngoài chậm hơn 10 lần
zeta_course = 1.0; 
Kp_course = (2*zeta_course*wn_course*Va)/g;
Ki_course = (wn_course^2 * Va)/g;

C_course = Kp_course + Ki_course/s;

% --- 3. KIỂM ĐỊNH TỔNG THỂ ---
L_total = C_course * G_course;
T_total = feedback(L_total, 1);

% --- VẼ ĐỒ THỊ KIỂM CHỨNG ---
figure('Name', 'AUTOPILOT CHUONG 6: COURSE HOLDING');
subplot(2,1,1);
step(T_total); grid on;
title('STEP RESPONSE: Kha nang bam huong bay (Course Tracking)');

subplot(2,1,2);
margin(L_total); % Soi do ben vung truoc gio bao
title('BODE PLOT: Soi du tru pha cua ca he thong Autopilot');