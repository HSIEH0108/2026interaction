//week11_3_processing_joystick_serial
//要把Arduino的資料,用USB讀入
import processing.serial.*; //使用usb外掛
Serial myPort;
void setup(){
  size(200,200);
  myPort = new Serial(this, "COM3" ,9600);
}
int x = 0, y = 0, sw = 0;
void draw(){
  background(255);
  if (myPort.available() >= 3){
    x = (int)myPort.read();
    y = (int)myPort.read();
    sw = (int)myPort.read();
    myPort.read();
  }
  ellipse(x+128, y+128, 8, 8);
}  
