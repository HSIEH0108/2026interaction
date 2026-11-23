import processing.serial.*;

Serial myPort;
float playerX;
int joyX = 512;
int fireBtn = 0;
int prevFireBtn = 0;
int lastShotTime = 0;
int score = 0;

ArrayList<Float> bulletX = new ArrayList<Float>();
ArrayList<Float> bulletY = new ArrayList<Float>();

// 敵機資料
ArrayList<Float> enemyX = new ArrayList<Float>();
ArrayList<Float> enemyY = new ArrayList<Float>();
ArrayList<Boolean> enemyAlive = new ArrayList<Boolean>();
float enemyDir = 1;     // 1 = 向右，-1 = 向左
float enemySpeed = 1.6;

void setup() {
  size(600, 800);
  playerX = width / 2.0;

  printArray(Serial.list());
  if (Serial.list().length > 1) {
    String portName = Serial.list()[1]; // 你的 Maker UNO 在 COM3 (索引 1)
    myPort = new Serial(this, portName, 9600);
    myPort.bufferUntil('\n');
  }

  initEnemies();
}

void initEnemies() {
  enemyX.clear();
  enemyY.clear();
  enemyAlive.clear();
  enemyDir = 1;

  int rows = 3;
  int cols = 6;
  float startX = 90;
  float startY = 90;
  float gapX = 75;
  float gapY = 55;

  for (int r = 0; r < rows; r++) {
    for (int c = 0; c < cols; c++) {
      enemyX.add(startX + c * gapX);
      enemyY.add(startY + r * gapY);
      enemyAlive.add(true);
    }
  }
}

void draw() {
  background(20);

  // 1. 搖桿控制戰機左右移動
  int deadZone = 60;
  int diff = joyX - 512;
  float speed = 0;
  if (abs(diff) > deadZone) {
    speed = map(diff, -512, 512, -6, 6);
  }
  playerX += speed;
  playerX = constrain(playerX, 30, width - 30);

  // 2. 按下搖桿按鈕發射子彈（偵測剛按下的瞬間 + 180ms 冷卻）
  if (fireBtn == 1 && prevFireBtn == 0 && millis() - lastShotTime > 180) {
    bulletX.add(playerX);
    bulletY.add(height - 85.0);
    lastShotTime = millis();
  }
  prevFireBtn = fireBtn;

  // 3. 檢查活著的敵機是否碰到左右邊界
  boolean hitEdge = false;
  for (int i = 0; i < enemyX.size(); i++) {
    if (!enemyAlive.get(i)) continue;
    float ex = enemyX.get(i) + enemyDir * enemySpeed;
    if (ex > width - 30 || ex < 30) {
      hitEdge = true;
      break;
    }
  }

  if (hitEdge) {
    enemyDir *= -1;
    for (int i = 0; i < enemyY.size(); i++) {
      enemyY.set(i, enemyY.get(i) + 22.0);
    }
  }

  // 4. 移動並畫出小蜜蜂敵機
  for (int i = 0; i < enemyX.size(); i++) {
    if (!enemyAlive.get(i)) continue;
    float ex = enemyX.get(i) + enemyDir * enemySpeed;
    float ey = enemyY.get(i);
    enemyX.set(i, ex);

    fill(255, 190, 40);
    noStroke();
    ellipse(ex, ey, 34, 24);
    fill(255, 255, 255, 180);
    ellipse(ex - 10, ey - 12, 14, 10);
    ellipse(ex + 10, ey - 12, 14, 10);
    fill(30);
    rectMode(CENTER);
    rect(ex - 4, ey, 4, 22);
    rect(ex + 6, ey, 4, 22);
  }

  // 5. 更新子彈位置、判斷是否擊中小蜜蜂並畫出子彈
  for (int i = bulletY.size() - 1; i >= 0; i--) {
    float by = bulletY.get(i) - 10.0;
    float bx = bulletX.get(i);
    boolean bulletHit = false;

    for (int j = 0; j < enemyX.size(); j++) {
      if (!enemyAlive.get(j)) continue;
      if (dist(bx, by, enemyX.get(j), enemyY.get(j)) < 24) {
        enemyAlive.set(j, false);
        bulletHit = true;
        score += 10;
        break;
      }
    }

    if (bulletHit || by < -20) {
      bulletY.remove(i);
      bulletX.remove(i);
    } else {
      bulletY.set(i, by);
      fill(255, 220, 80);
      noStroke();
      rectMode(CENTER);
      rect(bx, by, 6, 16);
    }
  }

  // 6. 畫出戰機
  fill(fireBtn == 1 ? color(255, 220, 80) : color(80, 200, 255));
  noStroke();
  triangle(playerX, height - 80, playerX - 22, height - 40, playerX + 22, height - 40);

  // 7. 顯示分數
  fill(255);
  textSize(20);
  text("Score: " + score, 20, 35);
}

void serialEvent(Serial p) {
  String data = p.readStringUntil('\n');
  if (data != null) {
    data = trim(data);
    String[] parts = split(data, ',');
    if (parts.length >= 2) {
      joyX = int(parts[0]);
      fireBtn = int(parts[1]);
    }
  }
}
