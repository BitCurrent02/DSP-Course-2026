# Automatic Clap Detection and Counting in MATLAB

I recorded an 8-second audio clip and wrote a MATLAB script to count the hand claps. The script prints the count and marks each detection on a time plot.

## How to run

Put `clap_detection.m` and `claps.wav` in the same folder. Run `clap_detection`after that the count appears in the Command Window and the ploting in a seperated window.

## How it works

I divide the sample indices by the sampling frequency `fs` to get the time in seconds. I take the absolute value of the audio samples so the positive and negative parts of a clap can both contribute to the average filter.

I then apply the moving average filter.

```matlab
magnitude = abs(x);
M = round(0.020 * fs);
h = ones(1,M)/M;
amplitude = conv(magnitude,h,'same');
```

At 44.1 kHz, the 20 ms window contains 0.020 s × 44,100 samples/s = 882 samples. Each sample has the same weight and because of that its a moving average filter. This is the finite impulse response (FIR) filter principle.

I set the threshold to 20% of the maximum smoothed amplitude. The first sample above the threshold counts as a clap. I count the next clap only when at least 0.20 s has passed since the last sample above the threshold. Because of that several peaks from one clap groups these into a single detection.

## Example result

The example plot shows four detections. The first clap has two close peaks and a single red circle. The circle marks the moment the signal first crosses the threshold.
