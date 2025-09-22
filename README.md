# Magnetic Vibration Sensor using Faraday's Law

This repository contains the full project for the design, fabrication, and calibration of a low-cost magnetic vibration sensor. The system is capable of measuring low-frequency vibrations (1-10 Hz) by detecting the voltage induced by a moving magnet according to Faraday's Law of Electromagnetic Induction. The project was completed as the final requirement for the Measurement Systems course at the University of Tehran.


### Key Features & Concepts
* **Sensing Principle:** Faraday's Law of Electromagnetic Induction.
* **Hardware:** Custom-built sensor (magnet on a cantilever beam, transformer coil), Arduino Uno, DC motor for calibration.
* **Signal Conditioning:** Analog RC low-pass filter and a non-inverting op-amp for amplification.
* **Data Acquisition:** Arduino Uno sampling at 1 kHz using timer interrupts.
* **Analysis:** Real-time data logging and post-processing with MATLAB, including Fast Fourier Transform (FFT) for frequency spectrum analysis.
* **Frequency Range:** Calibrated and validated for vibrations between 1-5 Hz, with the ability to measure the ~13.4 Hz natural frequency of a cantilever beam.

---

## Project Overview

The goal of this project was to build a complete measurement system from fundamental principles. This involved designing the physical sensor, developing the signal conditioning electronics, writing firmware for data acquisition, and creating analysis scripts for calibration and measurement.

### 1. Sensor Design and Fabrication

The sensor consists of a permanent magnet mounted on the end of a flexible cantilever beam. A stationary coil (sourced from a small transformer winding) is placed beneath the magnet. When the beam vibrates, the relative motion between the magnet and the coil induces a voltage proportional to the velocity of the magnet.

For calibration, a controlled vibration source was built using a DC motor with a magnet attached to its shaft. The motor's speed was precisely controlled via PWM and measured with an opto-switch encoder.

### 2. Signal Conditioning and Electronics

The raw, low-amplitude AC signal from the coil is processed by a two-stage analog circuit:
1.  **RC Low-Pass Filter:** An RC filter with a cutoff frequency of ~15.9 Hz is used to remove high-frequency noise.
2.  **Non-Inverting Op-Amp Amplifier:** The filtered signal is amplified with a gain of 11 to scale it appropriately for the Arduino's ADC.

### 3. Data Acquisition and Analysis

An Arduino Uno is used to sample the conditioned analog signal at a rate of 1 kHz. A MATLAB script communicates with the Arduino to trigger and log data. The captured time-domain signal is then analyzed using FFT to extract the dominant vibration frequency.


### 4. Calibration and Results

The sensor was successfully calibrated against the motor-driven source at frequencies of 1, 2, 3, 4, and 5 Hz. The FFT analysis of the sensor's output consistently and accurately identified the reference frequencies with minimal error.

The system was also used to measure the natural frequency of the cantilever beam itself, which was determined to be approximately **13.4 Hz** through both FFT and peak-interval analysis of the free-vibration data.