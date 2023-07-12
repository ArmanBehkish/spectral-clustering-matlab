function X = generateEllipses()

    % First ellipse parameters
    center1 = [0, 0, 0];     % Center of the first ellipse
    radii1 = [6, 4, 0.5];    % Radii of the first ellipse in x, y, and z directions
    
    % Second ellipse parameters
    center2 = center1;                      % Center of the second ellipse (same as the first)
    radii2 = [2, 2.5, 1];                    % Radii of the second ellipse in x, y, and z directions
    rotation_angle = pi/4;                   % Angle by which the second ellipse is rotated (orthogonal)
    
    % Number of points to generate
    numPoints = 500;
    
    % Generate random perturbations for the first ellipse
    perturbations1 = 0.2 * randn(numPoints, 3);
    
    % Generate angles evenly spaced between 0 and 2*pi for the first ellipse
    theta1 = linspace(0, 2*pi, numPoints);
    
    % Calculate the x, y, and z coordinates of the points for the first ellipse
    x1 = center1(1) + radii1(1) * cos(theta1)' + perturbations1(:, 1);
    y1 = center1(2) + radii1(2) * sin(theta1)' + perturbations1(:, 2);
    z1 = center1(3) + radii1(3) * perturbations1(:, 3);
    
    % Generate random perturbations for the second ellipse
    perturbations2 = 0.2 * randn(numPoints, 3);
    
    % Generate angles evenly spaced between 0 and 2*pi for the second ellipse (after rotation)
    theta2 = theta1 + rotation_angle;
    
    % Calculate the x, y, and z coordinates of the points for the second ellipse
    x2 = center2(1) + radii2(1) * cos(theta2)' + perturbations2(:, 1);
    y2 = center2(2) + radii2(2) * sin(theta2)' + perturbations2(:, 2);
    z2 = center2(3) + radii2(3) * perturbations2(:, 3);
    
    % Combine the x, y, and z coordinates into a 3D points matrix for both ellipses
    points = [x1(:), y1(:), z1(:); x2(:), y2(:), z2(:)];
    

    X = points;

