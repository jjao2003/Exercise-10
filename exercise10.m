% Define the coefficients for the 5-point moving average filter
b1 = [1 1 1 1 1];
a1 = 1;

% Define the coefficients for the 9-point moving average filter
b2 = [1 1 1 1 1 1 1 1 1];
a2 = 1;

%% 5-Point Moving Average Filter Analysis

% Calculate the frequency response
[H1, w1] = freqz(b1, a1);

% Calculate the pole-zero representation
[z1, p1, k1] = tf2zpk(b1, a1);

% Plot the magnitude response
figure;
subplot(2, 1, 1);
plot(w1/(2*pi), abs(H1));
title('Magnitude Response of 5-Point MAF');
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Magnitude');
grid on;

% Plot the pole-zero plot
subplot(2, 1, 2);
zplane(z1, p1);
title('Pole-Zero Plot of 5-Point MAF');
grid on;

%% 9-Point Moving Average Filter Analysis

% Calculate the frequency response
[H2, w2] = freqz(b2, a2);

% Calculate the pole-zero representation
[z2, p2, k2] = tf2zpk(b2, a2);

% Plot the magnitude response
figure;
subplot(2, 1, 1);
plot(w2/(2*pi), abs(H2));
title('Magnitude Response of 9-Point MAF');
xlabel('Normalized Frequency (\times\pi rad/sample)');
ylabel('Magnitude');
grid on;

% Plot the pole-zero plot
subplot(2, 1, 2);
zplane(z2, p2);
title('Pole-Zero Plot of 9-Point MAF');
grid on;