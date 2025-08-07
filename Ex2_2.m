%Exercise 2
range = load('2.mat');

%Set step1 and step2
step1 = 0.005;
step2 = 0.001;

%Execution for 2-, 3-, 4-order filter
for p = [2 3 4]
    i = p;
    w1 = zeros(p, 300);
    w2 = zeros(p, 300);
    
    for n = 1: length(range.u) - 1
        %Initialization of u
        u = zeros(1, p);                 
        if n < p
            u(1: n) = range.u(n: -1: n - (p - i));
            i = i - 1;
        else
            u = range.u(n: -1: n - p + 1);
        end
         

        %Calculation of the coefficients for the 2 filters
        w1(:, n + 1) = w1(:, n) + step1 * (range.y(n) - u * w1(:, n)) * transpose(u);    
        w2(:, n + 1) = w2(:, n) + step2 * (range.y(n) - u * w2(:, n)) * transpose(u); 
    end
    
    figure();
    grid on; hold on;
    title(sprintf("Adaptive filter coefficients %dth order", p));
    w1_legend = strings(1, p);
    w2_legend = strings(1, p);
    
    %Plot of all coefficients for a given p
    for k = 1: p 
        plot(w1(k, :),  '-', 'linewidth', 1); 
        w1_legend(k) = sprintf('w_n[%d], ì = %.4f', k - 1, step1);
    end
    
    for k = 1: p 
        plot(w2(k, :),  '-', 'linewidth', 1);
        w2_legend(k) = sprintf('w_n[%d], ì = %.4f', k - 1, step2);
    end
    
    legend([w1_legend(1: p); w2_legend(1: p)]);
    xlabel('Samples');
    ylabel('FIR filter coefficient width via LMS');
end