%% CHƯƠNG 6: MASTER AUTOPILOT - CHỐNG LẠI THẾ GIỚI
clear; clc; close all;

s = tf('s');

% --- 1. NHÂN: THÔNG SỐ MÔI TRƯỜNG (BIẾN ĐỔI KHÍ HẬU) ---
rho_air = [1.2, 0.8]; % Mật độ không khí: 1.2 (Sài Gòn), 0.8 (Đỉnh núi cao)
altitude_sensor = 1500; % Giả sử Drone đang ở độ cao 1500m

% NỘI SUY (Interpolation): Ai là phi công? Chính là dòng lệnh này!
% Nó tính toán tỷ lệ môi trường để chọn bộ Gain phù hợp.
current_rho = interp1([0, 3000], rho_air, altitude_sensor); 

% --- 2. QUẢ: HÀM TRUYỀN THAY ĐỔI THEO MÔI TRƯỜNG ---
% Không khí loãng (rho thấp) làm cánh quạt mất lực -> Hệ thống bị "lì" hơn
I = 0.01; 
G_plant = (current_rho / 1.2) * (1 / (I*s^2 + 0.01*s));

% --- 3. ĐỒ CHƠI MASTER: PID CASCADED (VÒNG TRONG & VÒNG NGOÀI) ---

% A. Vòng trong (Rate Loop) - Phải cực nhanh
wn_in = 20; zeta_in = 0.707;
Kp_in = I * wn_in^2;
Kd_in = 2 * zeta_in * wn_in * I;
C_inner = Kp_in + Kd_in*s; 

% B. Vòng ngoài (Attitude Loop) - Chậm hơn 5 lần
wn_out = 4; zeta_out = 1.0; % Hệ Cine (Zeta=1)
Kp_out = wn_out^2 / (current_rho / 1.2); % Tự tăng Gain khi khí loãng
C_outer = Kp_out + 0.5/s; % Thêm Ki để trị sai số xác lập

% --- 4. KIỂM ĐỊNH "THANH KIẾM" MASTER ---
L_total = C_outer * feedback(C_inner * G_plant, 1); % Vòng lặp chồng nhau
T_total = feedback(L_total, 1);

% --- 5. VẼ ĐỒ THỊ ĐỂ THẤY SỰ ÁC CHIẾN ---
figure('Name', 'HE THONG THICH NGHI VOI MOI TRUONG');

% Soi Step Response: Dù ở độ cao nào, đồ thị vẫn phải đẹp
subplot(2,1,1); step(T_total); grid on;
title(['Step Response tai do cao ', num2str(altitude_sensor), 'm']);
ylabel('Goc nghieng (deg)');

% Soi Nyquist: Xem có né được điểm (-1,0) thần thánh không
subplot(2,1,2); nyquist(L_total); grid on;
axis([-2 1 -1.5 1.5]);
title('Nyquist: Ne "Tu huyet" bat chap bien doi khi hau');

fprintf('Master Note: Gain hien tai da duoc tu dong dieu chinh theo do cao!\n');