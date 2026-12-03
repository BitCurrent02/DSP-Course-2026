[x, fs] = audioread('claps.wav');
t = (0:length(x)-1) / fs;

% Smooth the amplitude over 20 ms
magnitude = abs(x);
M = round(0.020 * fs);
h = ones(1,M)/M;
amplitude = conv(magnitude,h,'same');
threshold = 0.20 * max(amplitude);

% Count a new clap after a quiet gap of at least 0.20 s
clapSamples = [];
lastLoudSample = -fs;

for n = 1:length(x)
    if amplitude(n) > threshold
        if n - lastLoudSample >= 0.20 * fs
            clapSamples(end+1) = n;
        end
        lastLoudSample = n;
    end
end

fprintf('Detected claps: %d\n', length(clapSamples));

plot(t, amplitude)
hold on
yline(threshold, '--g')
plot(t(clapSamples), amplitude(clapSamples), 'ro')
hold off
xlabel('Time (s)')
ylabel('Amplitude')
title('Automatic Clap Detection')
legend('Smoothed amplitude', 'Threshold', 'Detected clap')
grid on