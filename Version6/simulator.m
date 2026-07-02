function newstate = simulator(thrust, state)
% Calculates the new value of the variables after each iteration
%
%2.3.1 Calculate the acceleration.

%  2.3.1.1 Calculate the total mass.
state.m = state.fixedmass + state.fuelmass;
    % 2.3.1.1.1 Use Euler's Method to find the next fuel mass per iteration
    state.fuelmass = state.fuelmass + state.B .* -1 .* abs(thrust) .* state.dt;
    % 2.3.1.1.2 Prevent fuel mass from going below 0 and make thrust 0 
    if state.fuelmass < 0
        state.fuelmass = 0;
        thrust = 0;
    end
%  2.3.1.2 Calculate the force.
totalforce = thrust - (state.m .* state.g) - (state.k .* state.v .* abs(state.v));
%  2.3.1.3 Use Newton's second law to calculate the acceleration.
state.a = totalforce ./ state.m;
%  2.3.2 Use Euler's method to find the position at the next step.
state.h = state.h + state.v * state.dt;
% 2.3.3 Use Euler's method to find the velocity at the next step.
state.v = state.v + state.a * state.dt;
%       2.3.4 Increase the time by dt.
state.t = state.t + state.dt;

newstate = state;
end