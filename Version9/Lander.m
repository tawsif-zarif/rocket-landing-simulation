% A design for a simulated rocket landing. 
% Simulation uses Euler's Method to predict next steps. 
% Lander starts at 3000 metres high, and hopes to land gently by use of a controller.

% **** Main Script *****
% 0. Clear workspace etc for new run
clear variables
clc
close all
% 1. Initialise the values.

%    1.1 Set the Model Parameters.
    state.fixedmass = 500;  % kg Rocket Mass with no fuel
    state.fuelmass = 1500;  % kg
    state.g = 9.81;         % Acceleration due to gravity ms^-2
    state.a = -state.g;     % Acceleration ms^-2
    state.v = -300;         % Velocity ms^-1
    state.h = 3000;         % Height m
    state.t = 0;            % Time s
    state.dt = 0.1;         % Step size s
    maxiters = 10000;        % maximum number of iterations
    state.k = 1./3;         % drag coefficient
    state.B = 0.001;        % coefficient for burn rate
    state.vtarget = 0;      % target velocity
    state.slope1 = -0.1;    % first slope of target velocity
    state.intercept1 = -1;   % first intercept of target velocity
    state.m = state.fixedmass + state.fuelmass; % total initial mass of aircraft
    Hpoints = [0 1500 3000]; % horizontal split points of the function                 
    Vpoints = [-1 -220 -300]; % vertical split points of the function
    lines = findLines(Hpoints, Vpoints);
%    1.2 Initialise vectors to store the data to plot.
    H = nan(1,maxiters);
    V = nan(1,maxiters);
    A = nan(1,maxiters);
    T = nan(1,maxiters);
    M = nan(1,maxiters);
    V_T = nan(1,maxiters);
for k = 1:maxiters
    T(k) = state.t + (k-1)*state.dt;
end
    iters = 0;
% 2. Repeat for each time step while the lander is above the ground.
    while (state.h) >= 0 && (iters < maxiters)
%    2.1 Store the data to plot later.
    iters = iters + 1;
    H(iters) = state.h;
    V(iters) = state.v;
    A(iters) = state.a;
    M(iters) = state.fuelmass;
    state.vtarget = getPWL(lines, H(iters));
    V_T(iters) = state.vtarget;
%    2.2 Get the thrust from the controller.
    thrust = ThrustControl(state);
%    2.3 Run the simulator to predict what will happen over the next time step.
    state = simulator(thrust, state);
    end
H = H(1: iters-1);
V = V(1: iters-1);
A = A(1: iters-1);
T = T(1: iters-1);
M = M(1: iters-1);
V_T = V_T(1: iters-1);

msg1 = "Mass at landing: " + state.m;
msg2 = "Velocity at landing " + V(1, end);
msg3 = "Time at landing " + T(1, end);
disp(msg1)
disp(msg2)
disp(msg3)
% 3. Plot the data.
PlotGraphs(A,V,H,M,T,V_T)
CheckCriteria(A,V,M)
