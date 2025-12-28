clear; clc; close all;

%% 1. THÔNG SỐ VẬT LÝ & ĐIỀU KHIỂN
a_phi1 = 0.5; a_phi2 = 10;
s = tf('s');
P_phi = a_phi2 / (s^2 + a_phi1*s); % Hàm truyền Drone

% Giả sử mày đang dùng bộ Gain hôm trước (Overshoot ~19%)
omega_n = 10; zeta = 0.707;
kp = (omega_n^2) / a_phi2;
kd = (2 * zeta * omega_n - a_phi1) / a_phi2;
C = kp + kd*s; % Bộ điều khiển PD

%% 2. VẼ ĐA ĐỒ THỊ (FULL OPTION)
figure('Name', 'TỐI ƯU HỆ THỐNG ĐA VÒNG', 'NumberTitle', 'off');

% --- CỬA SỔ 1: STEP RESPONSE (Thanh - Thời gian) ---
subplot(2,2,1);
T = feedback(C*P_phi, 1);
step(T); grid on;
title('1. STEP RESPONSE: Soi vọt lố & Tốc độ');

% --- CỬA SỔ 2: BODE PLOT (Sắc - Tần số) ---
subplot(2,2,2);
margin(C*P_phi); grid on;
title('2. BODE PLOT: Soi độ trễ & Sự ổn định');

% --- CỬA SỔ 3: ROOT LOCUS (Vận mệnh - Giới hạn) ---
subplot(2,2,3);
rlocus(P_phi * (1 + (kd/kp)*s)); grid on;
title('3. ROOT LOCUS: Soi giới hạn đỏ của Gain');

% --- CỬA SỔ 4: NYQUIST (Phán xét cuối cùng) ---
subplot(2,2,4);
nyquist(C*P_phi); grid on;
title('4. NYQUIST: Kiểm tra ổn định vòng kín');

fprintf('Hệ số hiện tại: Kp = %.2f, Kd = %.2f\n', kp, kd);