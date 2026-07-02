function PlotGraphs(Va,Vv,Vh,Vt)
%This takes in four vectors for acceleration, velocity, height and time
%Plots a graph for each vs time on one figure
figure;
sgtitle('Version 1: Constant Mass and Constant Thrust Model')
tiledlayout(3,1)
nexttile
axis([0 300 0 10^5])
plot(Vt, Vh, 'r')
ylabel('height (m)')
hold on
nexttile
axis([0 300 0 600])
plot(Vt, Vv, 'r')
ylabel('velocity (ms^-1)')
hold on
nexttile
axis([0 300 0 2])
plot(Vt, Va, 'r')
ylabel('acceleration (ms^-2)')
xlabel('time (s)')
[minA, idxA1] = min(Va);
[maxA, idxA2] = max(Va);
msg1 = "Minimum acceleration is " + minA;
msg2 = "Time of minimum acceleration is " + Vt(idxA1);
msg3 = "Maximum acceleration is " + maxA;
msg4 = "Time of maximum acceleration is " + Vt(idxA2);
disp(msg1)
disp(msg2)
disp(msg3)
disp(msg4)
end