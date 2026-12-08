tic
clc
clear all
close all
rng default
LB=[110 110 110 110 110];      
UB=[130 130 130 130 130];       
% LB=[112 112 112 112 112];       
% UB=[128 128 128 128 128]; 
% LB=[114 114 114 114 114];       
% UB=[126 126 126 126 126];
% LB=[116 116 116 116 116];      
% UB=[124 124 124 124 124];    
% LB=[118 118 118 118 118];      
% UB=[122 122 122 122 122];      
% LB=[120 120 120 120 120];      
% UB=[120 120 120 120 120];  
% PSO parameter values
m=5;            % number of variables
n=20;           % population size
wmax=0.9;       % inertia weight
wmin=0.4;       % inertia weight
c1=2;           % acceleration factor
c2=2;           % acceleration factor
maxite=30; 
maxrun=10;
for run=1:maxrun
    run
    % PSO initialization---------------------------------------------start
    for i=1:n
        for j=1:m
            x0(i,j)=LB(j)+rand()*(UB(j)-LB(j));
        end
    end
    x=x0;       % initial population
    v=0.1*x0;   % initial velocity
    for i=1:n
        f0(i,1)=prob5(x0(i,:));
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
            f(i,1)=prob5(x(i,:));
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
    %PSO% algorithm----------------------------------------------------end
    gbest;
    fvalue=prob5(gbest(1,:));
    fff(run)=fvalue
    rgbest(run,:)=gbest;
    disp(sprintf('--------------------------------------'));    
end

% PSO main% program----------------------------------------------------end
disp(sprintf('\n'));
disp(sprintf('********************************************************'));
disp(sprintf('Final Results-------------------------------------------'));
[bestfun,bestrun]=min(fff)
best_variables=rgbest(bestrun,:)
disp(sprintf('********************************************************'));
toc;
 %PSO convergence characteristic
plot(ffmin(1:ffite(bestrun),bestrun),'-k');
xlabel('Iteration');
ylabel('Minimum discharge');
title('PSO convergence characterstic')
%########################################################################
% --------------------------------------------------------------------end

            
        
        
    