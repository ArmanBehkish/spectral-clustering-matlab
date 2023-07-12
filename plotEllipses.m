close all
clear all

points = generateEllipses();

% Display the generated points
disp(points);

% Plot the points in 3D
figure;
plot3(points(:, 1), points(:, 2), points(:, 3), 'o');
xlabel('X');
ylabel('Y');
zlabel('Z');
title('Points in 3D Space');
grid on;