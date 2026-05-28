#include <Stepper.h>
#define STEPS 2048
Stepper stepper(STEPS, 13, 14, 12, 27); // 注意顺序：13,14,12,27

void setup() {
  stepper.setSpeed(5);
}

void loop() {
  stepper.step(512);   // 转 90°
  delay(1000);
  stepper.step(-512);  // 转回原位
  delay(1000);
}