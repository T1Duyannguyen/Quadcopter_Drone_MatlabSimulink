%% CHƯƠNG 5: THIẾT KẾ HỆ THỐNG ĐIỀU KHIỂN UAV - MASTER LEVEL
clear; clc; close all;

s = tf('s');

% --- 1. MÔ HÌNH VẬT LÝ (UAVBook) ---
% Giả sử đây là vòng Attitude (Góc nghiêng)
I = 0.01;           % Mô-men quán tính (máy càng to I càng lớn)
G_plant = 1/(I*s^2 + 0.01*s); % Hàm truyền lý tưởng có ma sát nhẹ

% --- 2. THIẾT KẾ BỘ ĐIỀU KHIỂN (PID + CHIẾN THUẬT NÉ TỬ THẦN) ---
wn = 10;            % Tần số tự nhiên (quy định tốc độ phản ứng)
zeta = 1.0;         % Hệ số giảm chấn (Zeta=1 là hệ chuẩn/Cine, không vọt lố)

% Tính toán Gain dựa trên Zeta và Wn (Phương trình đặc tính)
Kp = I * wn^2;
Kd = 2 * zeta * wn * I - 0.01;
Ki = 0.5;           % Khâu I để triệt tiêu sai số xác lập

C_pid = Kp + Ki/s + Kd*s; % Bộ PID Master

% --- 3. KIỂM CHỨNG BẰNG "4 GƯƠNG SOI" ---
L = C_pid * G_plant;        % Vòng hở (Open-loop) để soi Bode/Nyquist/RootLocus
T = feedback(L, 1);         % Vòng kín (Closed-loop) để soi Step Response

figure('Name', 'HE THONG DIEU KHIEN CHUAN MASTER - CHUONG 5');

% Gương 1: Step Response (Soi mượt & Vọt lố)
subplot(2,2,1); step(T); grid on;
title('1. STEP RESPONSE: Soi Vọt Lố (Tiêu chuẩn < 5%)');

% Gương 2: Bode Plot (Soi độ bao dung & Pin yếu)
subplot(2,2,2); margin(L); grid on;
title('2. BODE PLOT: Soi Dự Trữ Pha (Pm > 45 deg)');

% Gương 3: Root Locus (Soi giới hạn Gain/Vận mệnh)
subplot(2,2,3); rlocus(L); grid on;
title('3. ROOT LOCUS: Soi Giới Hạn Đỏ Của Gain');

% Gương 4: Nyquist (Né tử huyệt -1,0)
subplot(2,2,4); nyquist(L); grid on;
axis([-2 1 -1.5 1.5]); % Zoom vào điểm (-1,0) để soi cho kỹ
title('4. NYQUIST: NE DIEM TU THAN (-1,0)');