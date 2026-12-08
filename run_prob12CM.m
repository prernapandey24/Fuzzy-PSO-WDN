tic
clc
clear all
close all
rng default
% LB=[0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667]; 
% UB=[0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667 0.01667]; 
LB=[0.01818 0.01818 0.01818 0.01818 0.01818 0.01818 0.01818 0.01818 0.01818 0.01818 0.01818 0.01818]; 
UB=[0.01538 0.01538 0.01538 0.01538 0.01538 0.01538 0.01538 0.01538 0.01538 0.01538 0.01538 0.01538]; 
% LB=[0.01778 0.01778 0.01778 0.01778 0.01778 0.01778 0.01778 0.01778 0.01778 0.01778 0.01778 0.01778];
% UB=[0.01569 0.01569 0.01569 0.01569 0.01569 0.01569 0.01569 0.01569 0.01569 0.01569 0.01569 0.01569];
% LB=[0.01739 0.01739 0.01739 0.01739 0.01739 0.01739 0.01739 0.01739 0.01739 0.01739 0.01739 0.01739];
% UB=[0.016 0.016 0.016 0.016 0.016 0.016 0.016 0.016 0.016 0.016 0.016 0.016];
% LB=[0.01702 0.01702 0.01702 0.01702 0.01702 0.01702 0.01702 0.01702 0.01702 0.01702 0.01702 0.01702];
% UB=[0.01633 0.01633 0.01633 0.01633 0.01633 0.01633 0.01633 0.01633 0.01633 0.01633 0.01633 0.01633];
% PSO parameter values
m=12;           % number of variables
n=30;           % population size
wmax=0.9;       % inertia weight
wmin=0.4;       % inertia weight
c1=0.25;           % acceleration factor cognitive learning rate
c2=0.25;           % acceleration factor social learning rate

% LB=[120];
% UB=[120];
% xgbest(1,m)=0;
% PSO main program --------------------------------------------------start
maxite=50;      % set maximum number of iteration
maxrun=10;      % set maximum number of runs need to be
for run=1:maxrun
    run
    % PSO initialization---------------------------------------------start
    for i=1:n
        for j=1:m
%             x0(i,j)=round(LB(j)+rand()*(UB(j)-LB(j)));  % round off gives
%                                         incorrect results for pipe179DW
            x0(i,j)=LB(j)+rand()*(UB(j)-LB(j));
        end
    end
    x=x0;       % initial population
    v=0.1*x0;   % initial velocity
    for i=1:n
        f0(i,1)=prob12CM(x0(i,:));
    end
    [fmin0,index0]=min(f0);
    pbest=x0;                    % initial pbest  
    gbest=x0(index0,:);          % initial gbest
    % PSO initialization-----------------------------------------------end
    
    % PSO % algorithm------------------------------------------------start
    ite=1;
    tolerance=1;
    while ite<=maxite && tolerance>10^-12
        w=wmax-(wmax-wmin)*ite/maxite;      %update inertial weight
       
        % PSO velocity updates
        for i=1:n
            for j=1:m
                v(i,j)=w*v(i,j)+c1*rand()*(pbest(i,j)-x(i,j))...
                +c2*rand()*(gbest(1,j)-x(i,j));
            end
        end
        
        % PSO position updodate
        for i=1:n
            for j= 1:m
                x(i,j)=x(i,j)+v(i,j);
            end
        end
        
        % handling boundary violations
        for i=1:n
            for j=1:m
                if x(i,j)<LB(j)
                    x(i,j)=LB(j);
                elseif x(i,j)>UB(j)
                    x(i,j)=UB(j);
                end
            end
        end
        
        % evaluating fitness
        for i=1:n
            f(i,1)=prob12CM(x(i,:));
        end
        
        % updatinfg pbest and fitness
        for i=1:n
            if f(i,1)<f0(i,1)
                pbest(i,:)=x(i,:);
                f0(i,1)=f(i,1);
            end
        end
        [fmin,index]=min(f0);       % finding out the best particle
        ffmin(ite,run)=fmin;        % storing best fitness
        ffite(run)=ite;             % storing iteration count
        
        % updating gbest and best fitness
        if fmin<fmin0
            gbest=pbest(index,:);
            fmin0=fmin;
        end
        
        % calculating tolerance
%         if ite>100
%             tolerance=abs(ffmin(ite-100,run)-fmin0);
           if ite>10
            tolerance=abs(ffmin(ite-10,run)-fmin0);

        end
        
        %displaying iterative results
        if ite==1
            disp(sprintf('Iteration    Best particle      Objective fun'));
        end
        disp(sprintf('%8g      %8g          %8.4f',ite,index,fmin0));
        ite=ite+1;
    end
    
%     % PSO% algorithm-------------------------------------------------end
    gbest;
    fvalue=prob12CM(gbest(1,:));
    fff(run)=fvalue
    rgbest(run,:)=gbest;
    disp(sprintf('--------------------------------------'));
end
% hmax=max(h);
% hmin=min(h);
% qmax=max(q);
% qmin=min(q);
%  toc;
% % PSO main% program----------------------------------------------------end
disp(sprintf('\n'));
disp(sprintf('********************************************************'));
disp(sprintf('Final Results-------------------------------------------'));
[bestfun,bestrun]=min(fff)
best_variables=rgbest(bestrun,:)
disp(sprintf('********************************************************'));
toc;
% %PSO convergence characteristic
plot(ffmin(1:ffite(bestrun),bestrun),'-k');
xlabel('Generation');
ylabel('Absolute disharge for pipe 9 L/s');
title('PSO convergence characterstic')
% %##########################################################################
% -----------------------------------------------------------------------end

            
        
        
    