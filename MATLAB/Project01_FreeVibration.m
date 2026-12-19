% RAILWAY WAGON VERTICAL VIBRATION
% Stage 01 - System Parameters

% Parameters
m = 10000; % mass kg
k = 1e6; % suspension stiffness, N/m
c = 30*1e3; % damping coefficient, Ns/m

% Initial condition
x0 = 0.01; % initial displacement, m
v0 = 0; % initial velocity, m/s

% Natural angular frequency on mass spring system
wn = sqrt(k/m);

% Natural frequency
fn = wn/(2*pi);

% Critical damping coefficient
ccr = 2*sqrt(k*m);

% Damping ratio
zeta = c/ccr;

% Damped natural frequency
wd = wn*sqrt(1-zeta^2);

% Display results
fprintf('Natural angular frequency: %.4f rad/s\n', wn);
fprintf('Natural frequency: %.4f Hz\n', fn);
fprintf('Critical damping coefficient: %.2f Ns/m\n', ccr);
fprintf('Damping ratio: %.4f\n', zeta);
fprintf('Damped natural frequency: %.4f rad/s\n', wd);


%% NOTE: 
% Damping ratio	Classification
 % (\zeta=0\)	Undamped
 % (0<\zeta<1\)	Underdamped
 % (\zeta=1\)	Critically damped
 % (\zeta>1\)	Overdamped

  %% Lesson 02 — State-space formulation
 %
 % Governing equation:
 % m*x_ddot + c*x_dot + k*x = 0
 %
 % State variables:
 % x1 = x       (displacement, m)
 % x2 = x_dot   (velocity, m/s)
 %
 % State equations:
 % dx1/dt = x2
 % dx2/dt = -(k/m)*x1 - (c/m)*x2

 %% Lesson 03 - Numerical Simulation

 % State vector
 X0 = [x0; v0];

 % Simulation Time
 tspan = [0 10];


 % State-Space Equations
 odefun = @(t,X) [
     X(2);
     -(c/m)*X(2) - (k/m)*X(1)
     ];
 % Numerical Solution
 [t,X] = ode45(odefun, tspan, X0);

 % Extract state variables
 displacement = X(:,1);
 velocity = X(:,2);

 % Calculate acceleration
 acceleration = -(c/m)*velocity - (k/m)*displacement;

 %% Plot Simulation Results

 figure;

 subplot(3,1,1);
 plot(t, displacement, 'LineWidth', 1.5);
 grid on;
 ylabel('Displacement (m)');
 title('Railway Wagon Free Vibration');

 subplot(3,1,2);
 plot(t, velocity, 'LineWidth', 1.5);
 grid on;
 ylabel('Velocity (m/s)');

 subplot(3,1,3);
 plot(t, acceleration, 'LineWidth', 1.5);
 grid on;
 ylabel('Acceleration (m/s^2)');
 xlabel('Time (s)');


 %% Numerical Verification

 fprintf('\n--- Initial Conditions ---\n');

 fprintf('Initial displacement: %.4f m\n', displacement(1));

 fprintf('Initial velocity: %.4f m/s\n', velocity(1));

 fprintf('Initial acceleration: %.4f m/s^2\n', acceleration(1));

 fprintf('\n--- Final Conditions ---\n');

 fprintf('Final displacement: %.8f m\n', displacement(end));

 fprintf('Final velocity: %.8f m/s\n', velocity(end));

 fprintf('Final acceleration: %.8f m/s^2\n', acceleration(end));
 %%----------------------------------------------------
 %% Lesson 04

 % Damped oscillation period
 Td = (2*pi)/wd;

 % Initial spring force
 F_spring = -k*x0;

 % Initial damping force
 F_damper = -c*v0;

 % Initial acceleration 
 a0 = (F_spring + F_damper)/m;

 % Display results
fprintf('\n--- Theoretical Analysis ---\n');

fprintf('Natural frequency: %.4f Hz\n', fn);

fprintf('Damping ratio: %.2f\n', zeta);

fprintf('Damped frequency: %.4f rad/s\n', wd);

fprintf('Oscillation period: %.4f seconds\n', Td);

fprintf('Initial spring force: %.2f N\n', F_spring);

fprintf('Initial damping force: %.2f N\n', F_damper);

fprintf('Initial acceleration: %.2f m/s^2\n', a0);

%%--------------------------------------------------------
%% Lesson 05: Suspension Parameter Sensitivity Analysis.

% Experiment A
% Stiffness values
k_values = [500000, 1000000, 1500000];

% Initial conditions
X0 = [0.01; 0];

% Simulation time
tspan = [0 10];

% Figure preparations
figure;
hold on;
grid on;

% Loop through stiffness values

for i = 1:length(k_values)
    k = k_values(i);

    % State-space equation
    odefun = @(t,X) [
        X(2);
        -(c/m)*X(2) - (k/m)*X(1)
        ];
    % Numerical solution
    [t,X] = ode45(odefun, tspan, X0);

    % Extract displacement
    displacement = X(:,1);

    % Plot displacement response
    plot(t, displacement, 'LineWidth', 1.5);

end

xlabel('Time (s)');
ylabel('Displacement (m)');
title('Effect of Suspension Stiffness on Wagon Vibration');

legend('k = 500,000 N/m','k = 1,000,000 N/m', 'k = 1,500,000 N/m');

%% Experiment B — Effect of damping coefficient

% Fixed parameters
m = 10000;
k = 1e6;

% Damping coefficient values
c_values = [10000, 30000, 60000];

% Initial condition
X0 = [0.01; 0];

% Simulation time
tspan = [0 10];


% Prepare figure
figure;
hold on;
grid on;

% Loop through damping values
for i = 1:length(c_values)

    c = c_values(i);

    % State-space equations
    odefun = @(t,X) [
        X(2);
        -(c/m)*X(2) - (k/m)*X(1)
        ];

    % Numerical solution
    [t,X] = ode45(odefun, tspan, X0);

    % Extract displacement
    displacement = X(:,1);

    % Plot response
    plot(t, displacement, 'LineWidth', 1.5);

end

xlabel('Time (s)');
ylabel('Displacement (m)');
title('Effect of Damping on Wagon Vibration');

legend('c = 10,000 Ns/m','c = 30,000 Ns/m','c = 60,000 Ns/m');

m = 10000;
k = 1000000;
c_values= [10000, 30000, 60000];
for i = 1:length(c_values)
    c = c_values(i);
    wd = sqrt((k/m) - (c/(2*m))^2);
    fprintf('c = %d -> wd = %.4f rad/s -> f = %4d Hz\n', c, wd, wd/(2*pi));
end
%%-----------------------------------------------------

%% Experiment C - different initial displacement
m = 10000;
k = 1000000;
c = 30000;
v0 = 0;

x0_values = [0.005, 0.01, 0.02];

% Simulation time
tspan = [0 10];

% Prepare figure
figure;
hold on;
grid on;

% Loop through initial displacement values
for i = 1:length(x0_values)

    x0 = x0_values(i);

    % Initial state vector
    X0 = [x0; v0];

    % State-space equations
    odefun = @(t,X) [
        X(2);
        -(c/m)*X(2) - (k/m)*X(1)
        ];

    % Numerical solution
    [t,X] = ode45(odefun, tspan, X0);

    % Extract displacement
    displacement = X(:,1);

    % Plot response
    plot(t, displacement, 'LineWidth', 1.5);

end

xlabel('Time (s)');
ylabel('Displacement (m)');
title('Effect of Initial Displacement on Wagon Vibration');

legend('x0 = 5 mm', ...
    'x0 = 10 mm', ...
    'x0 = 20 mm');

%% Check displacement and time data (MATLAB vs. Simulink)

x0 = 0.01;

% Extract Simulink output from SimulationOutput object
x_sim = out.x_sim;

% Extract time and displacement data
t_sim = x_sim.Time;
displacement_sim = squeeze(x_sim.Data);

% MATLAB simulation data
t_matlab = t;
displacement_matlab = displacement;

% Check number of data points
fprintf('MATLAB data points: %d\n', length(t_matlab));
fprintf('Simulink data points: %d\n', length(t_sim));

%% Calculate Matlab displacement at Simulink

displacement_matlab_interp = interp1( ...  %% What interp do - It estimates MATLAB displacement values at the exact time points generated by Simulink
    t_matlab, displacement_matlab, t_sim, 'pchip');

%% Check error

error = displacement_sim - displacement_matlab_interp;

max_error = max(abs(error));
rmse = sqrt(mean(error.^2));

fprintf('Maximum absolute error: %.10f m\n', max_error);
fprintf('RMSE: %.10f m\n', rmse);

%% Plot the Comparison
figure;

plot(t_sim, displacement_sim, 'b-', 'LineWidth', 1.5);
hold on;

plot(t_sim, displacement_matlab_interp, 'r--', 'LineWidth', 1.5);

grid on;
xlabel('Time (s)');
ylabel('Displacement (m)');
title('MATLAB vs Simulink - Wagon Vertical Vibration');

legend('Simulink', 'MATLAB');

x0 = 0.01;
v0 = 0;

X0 = [x0; v0];

[t,X] = ode45(odefun, tspan, X0);

displacement = X(:,1);
velocity = X(:,2);

t_sim = x_sim.Time;
displacement_sim = x_sim.Data;

displacement_matlab_interp = interp1( ...
    t, displacement, t_sim, 'pchip');

error = displacement_sim - displacement_matlab_interp;

max_error = max(abs(error));
rmse = sqrt(mean(error.^2));

fprintf('Maximum absolute error: %.10e m\n', max_error);
fprintf('RMSE: %.10e m\n', rmse);

%-----------------------

fprintf('MATLAB initial displacement: %.6f m\n', displacement(1));
fprintf('Simulink initial displacement: %.6f m\n', displacement_sim(1));
fprintf('MATLAB maximum displacement: %.6f m\n', max(displacement));
fprintf('Simulink maximum displacement: %.6f m\n', max(displacement_sim));
