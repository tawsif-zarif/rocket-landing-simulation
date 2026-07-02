function [vLand,FuelLeft,maxAcc] = CheckCriteria(A,V,M)
% Given row vectors of results for acceleration, velocity, height, time and fuelmass,
% return a message that states if each criteria is passed. Also output key values:
% velocity at landing, fuelmass at landing, max acceleration.
vLand = V(end);
FuelLeft = M(end);
maxAcc = max(abs(A));

if abs(vLand) < 2
    msg = "Landing Velocity is "+vLand+", Criteria 1 Passed!";
    disp(msg)
else
    msg = "Landing Velocity is "+vLand+", Criteria 1 Failed.";
    disp(msg)
end 

if FuelLeft > 0
    msg = "Fuel left is "+FuelLeft+", Criteria 2 Passed!";
    disp(msg)
else
    msg = "Fuel left is "+FuelLeft+", Criteria 2 Failed.";
    disp(msg)
end

if maxAcc > 58.86
    msg = "Max acceleration is "+maxAcc+", Criteria 3 Failed.";
    disp(msg)
else
    msg = "Max acceleration is "+maxAcc+", Criteria 3 Passed!";
    disp(msg)
end

end