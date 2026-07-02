function PlotGraphs(Va,Vv,Vh,Vm,Vt,Vt_v)
%This takes in four vectors for acceleration, velocity, height and time
%Plots a graph for each vs time on one figure
figure;
sgtitle('Version 1: Constant Mass and Constant Thrust Model')
tiledlayout(4,1)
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
plot(Vt, Vt_v, 'r--')
hold on
legend('Lander Velocity', 'Target Velocity')
hold on
nexttile
axis([0 300 0 2])
plot(Vt, Va, 'r')
hold on
[Ma, Ima] = max(Va);
[Mi, Imi] = min(Va);
plot(Vt(Ima), Ma, 'x')
hold on
msg = join(["Maximum is", Ma]);
text(Vt(Ima)+0.2, Ma+0.2, msg)
plot(Vt(Imi), Mi, 'x')
hold on
msg1 = join(["Minimum is", Mi]);
text(Vt(Imi)+0.2, Mi+0.2, msg1)
ylabel('acceleration (ms^-2)')
hold on
nexttile
axis([0 50 0 1500])
hold on
plot(Vt, Vm, 'r')
hold on
[Mim, Imim] = min(Vm);
plot(Vt(Imim), Mim, 'x')
hold on 
msg2 = join(["Minimum is", Mim]);
text(Vt(Imim)+0.2, Mim+0.2, msg2)
ylabel('mass (kg)')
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