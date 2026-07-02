function thrust = ThrustControl(state)
% Defines the value of the thrust at any given point
% 2.2 Get the thrust from the controller.
Err = state.vtarget - state.v;
     % 2.2.1 Get a target velocity for current time step from Descent Planner
k = 1000;
     % 2.2.2 Find the thrust based on this target velocity
thrust = k*(Err) + (state.m.*state.g);

end