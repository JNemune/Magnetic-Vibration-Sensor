allData = [];
serialPort = 'COM5';
baudRate = 57600;
s = serialport(serialPort, baudRate);
flush(s);
disp('Push the button to start sampling');

while true
    dataLine = readline(s);

    if contains(dataLine, 'Start Sampling')
        disp('Sampling started. Reading data...');
        break;
    end

end

while true
    dataLine = readline(s);

    if contains(dataLine, 'Stop Sampling')
        disp('Sampling stopped.');
        break;
    else
        numericValue = str2double(dataLine);

        if ~isnan(numericValue)
            allData = [allData; numericValue]; % Append the new value to the array.
        end

    end

end

clear s;
%%
sample_freq = 1000
sample_time = 1 / sample_freq
duration = sample_time * length(allData)
time = sample_time:sample_time:duration;
plot(time, allData);
title('Collected Voltage Data for cantilever');
xlabel('time (S)');
ylabel('Voltage (V)');
%%
L = length(allData);
Y = fft(allData);
P2 = abs(Y / L); % The magnitude of the FFT, scaled by the length of the data
P1 = P2(1:floor(L / 2) + 1); % Take only the first half
P1(2:end - 1) = 2 * P1(2:end - 1); % Multiply by 2 to account for the removed half
f = sample_freq * (0:(L / 2)) / L;
figure; % Create a new figure for the FFT plot
plot(f, P1);
title('Single-Sided Amplitude Spectrum of the Voltage Data');
xlabel('Frequency (Hz)');
ylabel('Magnitude');
grid on;
