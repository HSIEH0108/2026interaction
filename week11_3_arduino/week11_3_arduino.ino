//week11_3_arduino_joystick_serial_
//將要跟 processing 互相溝通
void setup() {
  Serial.begin(9600);
  pinMode(2,INPUT_PULLUP);
}
int myAnalogRead(int pin){
  //利用map()函示,把 0...1023對應0...255
  return map(analogRead(pin),0,1023,0,255);
}

void loop() {
  Serial.write(myAnalogRead(A0));
  Serial.write(myAnalogRead(A1));
  if (digitalRead(2) == LOW) Serial.print("D"); //Down
  else Serial.print("U"); //UP沒按
  delay(10);
}
