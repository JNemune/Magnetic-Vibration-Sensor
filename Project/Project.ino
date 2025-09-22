#include <MsTimer2.h>
#include <TimerOne.h>

int sampling_frequency = 1000, samplingFlag = 0, samplingDuration = 5, counter = 0;
unsigned long lastIntruptTime = 0, lastClickTime = 0, lastSampleTime = 0, NumOfPulses = 0;
float frequency = 0.0, v_out = 0.0, PulsesPerRevolution = 4.0;

void setup()
{
  // put your setup code here, to run once:
  Serial.begin(57600);

  pinMode(A0, INPUT);
  pinMode(2, INPUT_PULLUP);
  pinMode(3, INPUT_PULLUP);

  attachInterrupt(digitalPinToInterrupt(2), count, FALLING);
  attachInterrupt(digitalPinToInterrupt(3), click, FALLING);

  Timer1.initialize(3000000.0);
  Timer1.attachInterrupt(calculate);

  MsTimer2::set(1000 / sampling_frequency, sample);
  MsTimer2::start();
}

void loop()
{
  // put your main code here, to run repeatedly:
  if (samplingFlag == 0)
  {
    Serial.print(v_out);
    Serial.print(",");
    Serial.println(frequency);
    delay(10);
  }
}

void count()
{
  if (millis() - lastIntruptTime > 5)
  {
    lastIntruptTime = millis();
    NumOfPulses++;
  }
}

void click()
{
  if (millis() - lastClickTime > 1000)
  {
    if (samplingFlag == 0)
    {
      Serial.println("Start Sampling");
      samplingFlag = 1;
      lastClickTime = millis();
    }
  }
}

void calculate()
{
  frequency = NumOfPulses / (3.0 * PulsesPerRevolution);
  NumOfPulses = 0;
}

void sample()
{
  v_out = float((analogRead(A0) / 1024.0)) * 5.0;
  if (samplingFlag == 1)
  {
    if (counter < samplingDuration * sampling_frequency)
    {
      Serial.println(v_out);
      counter++;
    }
    else
    {
      samplingFlag = 0;
      Serial.println("Stop Sampling");
      counter = 0;
    }
  }
}