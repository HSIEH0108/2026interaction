// week16_3_cave_game_many_layers
// 修改自 week16_2_cave_game
// 模仿皮克敏，地下洞窟的移動，有多層的背景會往後移
void setup() {
  size(600, 400);
}
void draw() {
  background(#0646C4);
  noStroke();
  fill(#675AFF); // 比較遠的背景,先畫
  float shift2 = frameCount % 350 / 5.0; // 往左移較慢
  for (int i=0; i<10; i++) rect(i*70-shift2, 150, 40, 150);

  // 皮克敏 (紅、黃、藍、紫)
  color[] c = {#FF0818, #FFDD2E, #0017FF, #D502E5};
  int[] xPos = {250, 220, 190, 160};
  for (int i=0; i<4; i++) {
    float x = xPos[i], y = 248 + sin(frameCount * 0.2 + i) * 3; // 走路彈跳
    int s = (i == 3) ? 5 : 0; // 紫皮克敏較胖
    fill(c[i]); ellipse(x, y, 18+s, 38+s); // 身體
    stroke(#2ECC40); strokeWeight(2); line(x, y-18, x-4, y-32); noStroke(); // 莖
    fill(i==0 ? #FF88BB : #44FF66); ellipse(x-7, y-33, 10, 5); // 葉子/花
    fill(255); ellipse(x+4, y-8, 5, 5); fill(0); ellipse(x+5, y-8, 2, 2); // 眼睛
  }

  // 下面是比較近的前景，在後面畫
  fill(#231C74);
  int shift = frameCount % 70; // 往左移的位移量
  for (int i=0; i<10; i++) rect(i*70-shift, 250, 50, 150);
  fill(#16114D); rect(0, 265, width, 135); // 補上底部地面層次
}
