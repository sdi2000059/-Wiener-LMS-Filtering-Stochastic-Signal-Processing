close all;
clear;

%Exercise 1
load ('1.mat');
range = 1: 300;


figure(1);
plot(range, d, 'blue'); 
grid on; hold on; 
plot(range, x,  'red'); 
title('Υπέρθεση επιθυμητού και θορυβημένου σήματος');
legend('Επιθυμητό', 'Θορυβημένο');
ylabel('Πλάτη των σημάτων d και x');
xlabel('Δείγματα');

%Autocorrelation of x
r_x = xcorr(x);
%Heterocorrelation of d, x
r_dx = xcorr(d, x);


%Execution for p = 10, 40, 80
p1 = 10;
w_opt = r_dx(300: 300 + p1 - 1) / toeplitz(r_x(300: 300 + p1 - 1));
    
%convolution of x[n] and w_opt
d_appr = conv(x, w_opt);
 
figure(2);

plot(d, 'blue'); 
grid on; hold on;  
plot(d_appr, 'red');
title('p = 10');
legend('Επιθυμητό', 'Ανακαμφθέν');
ylabel('Πλάτη');
xlabel('Δείγματα');
        
%Limitation to the first 300 samples
xlim([0,300]);
%---------------------------------------
p2=40;
w_opt = r_dx(300: 300 + p2 - 1) / toeplitz(r_x(300: 300 + p2 - 1));
    
%convolution of x[n] and w_opt
d_appr = conv(x, w_opt);

figure(3);

plot(d, 'blue'); 
grid on; hold on;  
plot(d_appr, 'red');
title('p = 40');
legend('Επιθυμητό', 'Ανακαμφθέν');
ylabel('Πλάτη');
xlabel('Δείγματα');
        
%Limitation to the first 300 samples
xlim([0,300]);

%------------------------
p3=80;
w_opt = r_dx(300: 300 + p3 - 1) / toeplitz(r_x(300: 300 + p3 - 1));
    
%convolution of x[n] and w_opt
d_appr = conv(x, w_opt);
    
figure(4);

plot(d, 'blue'); 
grid on; hold on;  
plot(d_appr, 'red');
title('p = 80');
legend('Επιθυμητό', 'Ανακαμφθέν');
ylabel('Πλάτη');
xlabel('Δείγματα');
        
%Limitation to the first 300 samples
xlim([0,300]);

