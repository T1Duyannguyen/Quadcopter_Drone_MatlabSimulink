%% BƯỚC 1: VẬT LÝ (Hàm truyền UAVBook)
s = tf('s');
I = 0.01; % Mô-men quán tính (Khối lượng và hình dáng Drone quyết định cái này)
P_model = 1 / (I*s^2 + 0.005*s); % Đây là cái xác con Drone

%% BƯỚC 2: ĐIỀU KHIỂN (PID)
% Thiết kế dựa trên chỉ số Zeta (Lý tưởng = 1.0)
wn = 15; zeta = 1.0; 
Kp = I*wn^2;
Kd = 2*zeta*wn*I - 0.005;
C = Kp + Kd*s; % Bộ điều khiển PD

%% BƯỚC 3: CHỨNG MINH (Đồ nghề Senior)
T = feedback(C*P_model, 1);
figure('Name','HE THONG TINH HOA');

subplot(2,2,1); step(T); grid on; title('1. STEP: Soi mượt (Time Domain)');
subplot(2,2,2); margin(C*P_model); grid on; title('2. BODE: Soi ổn định (Freq Domain)');
subplot(2,2,3); rlocus(C*P_model); grid on; title('3. ROOT LOCUS: Soi vận mệnh');
subplot(2,2,4); nyquist(C*P_model); grid on; title('4. NYQUIST: Soi an toàn');