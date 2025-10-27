#include <Servo.h>

const int trigPin = 10;
const int echoPin = 11;
long duration;
int distance;
Servo myServo;

void setup() {
  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);
  Serial.begin(9600);
  myServo.attach(12);
}

void loop() {
  // Sweep servo from 15° to 165°
  for (int angle = 15; angle <= 165; angle++) {
    myServo.write(angle);
    delay(10);
    distance = calculateDistance();

    // Send data in MATLAB-friendly format: "angle,distance\n"
    Serial.print(angle);
    Serial.print(",");
    Serial.println(distance);
  }

  // Sweep servo back from 165° to 15°
  for (int angle = 165; angle >= 15; angle--) {
    myServo.write(angle);
    delay(10);
    distance = calculateDistance();

    Serial.print(angle);
    Serial.print(",");
    Serial.println(distance);
  }
}

int calculateDistance() {
  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);
  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigPin, LOW);
  duration = pulseIn(echoPin, HIGH);
  distance = duration * 0.034 / 2;  // cm
  return distance;
}
