% A script to plot a piecewise linear flight plan

% Define three co-ordinates for the lines to go through
Hpoints = [0 1500 3000];                   % In vector form X = [x1 x2 x3]
Vpoints = [-1 -100 -300];                  %            and Y = [y1 y2 y3]
original2 = Vpoints(2);
its = 10;
vLv = nan(1,its);
mAv = nan(1,its);
fLv = nan(1,its);
vt_1500 = nan(1,its);

for k = 1:its
    Vpoints(2) = Vpoints(2) + (k/its)*(Vpoints(3) - Vpoints(2));
    %  Find intercepts and slopes, store as data structure lineCoeffs
    lineCoeffs = findLines(Hpoints,Vpoints);
    
    % For full range of heights (m), find the corresponding velocities (m/s), using function getPWLval
    heights = 0:1:3000;
    vTarget = getPWL(lineCoeffs,heights);
    vt_1500(k) = vTarget(1501);
    %{
    % Plot the flight plan
    plot(heights,vTarget);
    xlabel('Height (m)')
    ylabel('Target velocity (m/s)')
    grid 
    
    % Plot 3 original points to show fixed points where lines should pass through
    hold on
    plot(Hpoints,Vpoints,'ro','MarkerSize',10)
    title({'PWL Flight Plan'})
    
    % Move the x axis
    set(gca, 'XAxisLocation', 'top')
    Vpoints(2) = original2; 
    %}
    % Assign value of landing velocity, max Acc and fuel mass at landing to
    % vector
    Vpoints(2) = original2;
    [vLv(k), mAv(k), fLv(k)] = LanderFunc(lineCoeffs);
end
% Plot all with target velocity at 1500m on y-axis
figure;
tiledlayout(3,1)
nexttile
plot(vt_1500, vLv, 'r-o')
ylabel('Landing Velocity (m/s)')
xlabel('Target velocity at 1500m')
hold on
nexttile
plot(vt_1500, mAv, 'r-o')
ylabel('Max Acceleration (m/s^2)')
xlabel('Target velocity at 1500m')
hold on
nexttile
plot(vt_1500, fLv, 'r-o')
ylabel('Amount of fuel remaining (m)')
xlabel('Target velocity at 1500m')
hold on



%% Optional extra code to label the lines
% Line 1
xMid1=(Hpoints(2)-Hpoints(1))/2;
yMid1=(Vpoints(2)-Vpoints(1))/2;
Line1Label=sprintf('y=%0.2fx+%0.2f',lineCoeffs.gradients(1),lineCoeffs.intercepts(1));
t1=text(xMid1,yMid1,Line1Label,'HorizontalAlignment','center','Rotation',atand(lineCoeffs.gradients(1)));
% Line 2 label
xMid2=Hpoints(3)-(Hpoints(3)-Hpoints(2))/2;
yMid2=Vpoints(3)-(Vpoints(3)-Vpoints(2))/2;
Line2Label=sprintf('y=%0.2fx+%0.2f',lineCoeffs.gradients(2),lineCoeffs.intercepts(2));
%xintercept=-lineCoeffs.intercepts(2)/lineCoeffs.gradients(2)
t2=text(xMid2,yMid2,Line2Label,'HorizontalAlignment','center','Rotation',atand(lineCoeffs.gradients(2)));
t1.FontSize=14;
t2.FontSize=14;