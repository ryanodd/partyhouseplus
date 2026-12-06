event_inherited();
lifeMax = 200;
life = lifeMax;
dropRate = 0;
bossType = true;
var _bossName = "";

with (o31_Mas)
    _bossName = bossTextElfazar;

bossName = _bossName;
state = 10;
IMAGE_IDLE = 0;
IMAGE_BAT_SPAWN = 2;
IMAGE_CHAIN_SHOT = 3;
IMAGE_SLIDE_ATTACK = 4;
IMAGE_REAL_SLIDE = 6;
IMAGE_REAL_SHOOT = 8;
IMAGE_FAKE_SLIDE = 9;
IMAGE_FAKE_SHOOT = 11;
IMAGE_MORPH = 12;
atkPre = 10;
xPos = 2;
xPosPre = 2;
xPhantom = x;
xs[0] = 96;
xs[1] = 144;
xs[2] = 192;
xs[3] = 240;
xs[4] = 288;
tAnim = 0;
