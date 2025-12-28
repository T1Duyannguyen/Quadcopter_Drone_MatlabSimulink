 clc; close all;

%% 1. THÔNG SỐ VẬT LÝ 
a_phi1 = 0.5; 
a_phi2 = 10;
omega_n = 10; % Giữ nguyên độ nhạy

%% 2. THIẾT LẬP CÁC KỊCH BẢN TRADE-OFF
zeta_list = [0.707, 1.0, 1.5]; 
labels = {'Zeta=0.707 (Gắt - Overshoot cao)', 'Zeta=1.0 (Chuẩn - Overshoot 0%)', 'Zeta=1.5 (Lì - Cực êm)'};

figure; hold on; grid on;

for i = 1:length(zeta_list)
    z = zeta_list(i);
    
    % Công thức tính Gain theo kịch bản
    kp = (omega_n^2) / a_phi2;
    kd = (2 * z * omega_n - a_phi1) / a_phi2;
    
    % Xây dựng hàm truyền vòng kín
    s = tf('s');
    P_phi = a_phi2 / (s^2 + a_phi1*s); % Thân máy bay
    C_phi = kp + kd*s;                 % Bộ điều khiển PD
    T = feedback(C_phi * P_phi, 1);    % Vòng lặp kín
    
    % Vẽ phản ứng bước (Step Response)
    [y, t] = step(T, 0.7);
    plot(t, y, 'LineWidth', 2, 'DisplayName', labels{i});
    
    % Tính toán thông số để "khè" nhà tuyển dụng
    info = stepinfo(T);
    fprintf('--- Kịch bản: %s ---\n', labels{i});
    fprintf('Overshoot: %.2f %%\n', info.Overshoot);
    fprintf('Rise Time: %.3f s\n\n', info.RiseTime);
end

% Trang trí đồ thị chuyên nghiệp
title('PHÂN TÍCH TRADE-OFF: TỐC ĐỘ PHẢN ỨNG VS ĐỘ VỌT LỐ');
xlabel('Thời gian (giây)');
ylabel('Góc nghiêng (Radian)');
legend('Location', 'southeast');
line([0 0.7], [1.05 1.05], 'Color', 'r', 'LineStyle', '--'); % Đường giới hạn 5%
text(0.4, 1.07, 'Giới hạn 5% Overshoot của Gremsy', 'Color', 'r');
hold off;