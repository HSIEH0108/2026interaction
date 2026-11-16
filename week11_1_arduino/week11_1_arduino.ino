//week11_1_arduino_joystick_analogRead_A0_A1
//要把 joystick 的A0,A1接起來,讀資料,很吵的輸出聲音
void setup() {
  // put your setup code here, to run once:

}

void loop() {
  int x = analogRead(A0); //讀入 X 座標
  int y = analogRead(A1); //讀入 Y 座標
  tone(8,x); //會把X值很吵的輸出

}
