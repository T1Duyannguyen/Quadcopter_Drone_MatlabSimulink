clear; clc;

% Giả sử drone đang chúc đầu xuống 90 độ (Gimbal Lock)
phi = 0;      % Roll = 0
theta = pi/2; % Pitch = 90 độ (ĐIỂM CHẾT)
psi = 0;      % Yaw = 0

% Ma trận Jacobian (Chuyển từ Body rates sang Euler rates)
% Công thức: Euler_dot = J * Body_rates
% J = [ 1, sin(phi)*tan(theta), cos(phi)*tan(theta);
%       0, cos(phi),           -sin(phi);
%       0, sin(phi)/cos(theta), cos(phi)/cos(theta) ]

fprintf('Đang tính toán ma trận Jacobian tại Pitch = 90 độ...\n');

try
    J = [ 1, sin(phi)*tan(theta), cos(phi)*tan(theta);
          0, cos(phi),           -sin(phi);
          0, sin(phi)/cos(theta), cos(phi)/cos(theta) ];
    
    disp('Ma trận Jacobian thu được là:');
    disp(J);
catch
    fprintf('LỖI: Máy tính không thể tính toán vì chia cho 0!\n');
end

% Giải thích cho hội đồng:
% Khi theta = 90, tan(90) và 1/cos(90) sẽ tiến tới vô cùng.
% Lúc này Roll và Yaw đè lên nhau, drone mất 1 bậc tự do.