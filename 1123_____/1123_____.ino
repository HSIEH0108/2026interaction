const int VRX_PIN = A0;
const int SW_PIN = 2; // 對應 Maker UNO 的 L2 (D2)

void setup() {
  Serial.begin(9600);
  pinMode(SW_PIN, INPUT_PULLUP); // A2 也能當數位輸入並啟用內建上拉電阻
}

void loop() {
  int xVal = analogRead(VRX_PIN);
  int btnState = (digitalRead(SW_PIN) == LOW) ? 1 : 0;

  Serial.print(xVal);
  Serial.print(",");
  Serial.println(btnState);

  delay(20);
}
