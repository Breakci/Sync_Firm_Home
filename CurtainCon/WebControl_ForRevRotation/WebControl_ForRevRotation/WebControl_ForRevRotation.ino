#include <WiFi.h>
#include <WebServer.h>
#include <Stepper.h>

const char* ssid = "SmartCurtain";
const char* password = "12345678";

#define LED_PIN 2
#define STEPS_PER_REV 2048
Stepper stepper(STEPS_PER_REV, 13, 14, 12, 27); // 注意顺序！

WebServer server(80);

void runMotor(int steps) {
  Serial.print(">>> 正在运行电机，steps = ");
  Serial.println(steps); // 关键：打印实际参数！

  digitalWrite(LED_PIN, LOW); // LED 亮表示运行中

  // 让电机走指定步数
  stepper.step(steps);

  // ✅ 关键：运行结束后，将所有控制引脚设为 LOW（断电线圈）
  digitalWrite(13, LOW);
  digitalWrite(12, LOW);
  digitalWrite(14, LOW);
  digitalWrite(27, LOW);

  digitalWrite(LED_PIN, HIGH); // LED 灭
  Serial.println(">>> 电机已断电");
}

void handleOpen() {
  Serial.println("🟢 收到 OPEN 请求");
  runMotor(-2048); // 负值 = 反转（开窗帘）
}

void handleClose() {
  Serial.println("🔴 收到 CLOSE 请求");
  runMotor(2048);  // 正值 = 正转（关窗帘）
}

void handleRoot() {
  String html = R"rawliteral(
    <!DOCTYPE html>
    <html>
    <head><meta name="viewport" content="width=device-width">
    <title>Curtain controller</title></head>
    <body style="text-align:center; padding:20px;">
      <h2>Smart curtain</h2>
      <button onclick="fetch('/open').then(r=>r.text()).then(alert)" 
              style="font-size:20px; width:80%; background:#4CAF50; color:white; margin:10px;">OPEN</button>
      <button onclick="fetch('/close').then(r=>r.text()).then(alert)" 
              style="font-size:20px; width:80%; background:#f44336; color:white; margin:10px;">CLOSE</button>
    </body>
    </html>
  )rawliteral";
  server.send(200, "text/html", html);
}

void setup() {
  pinMode(LED_PIN, OUTPUT);
  digitalWrite(LED_PIN, HIGH);
  stepper.setSpeed(8);

  Serial.begin(115200);
  delay(1000);
  Serial.println("\n=== 启动完成 ===");

  WiFi.softAP(ssid, password);
  server.on("/", handleRoot);
  server.on("/open", handleOpen);
  server.on("/close", handleClose);
  server.begin();
}

void loop() {
  server.handleClient();
}