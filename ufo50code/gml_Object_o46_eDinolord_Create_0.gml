event_inherited();
lifeMax = 200;

if (global.numPlayers == 2)
    lifeMax = floor(lifeMax * 1.25);

life = lifeMax;
worth = 0;
bonusTimer = 3600;
tDraw = 0;
invincible = 3;
photoTrig = false;
spdAtk = 0;
spdIntro = 4;
spdHead = 0;
wImg = 0;
dir = 180;
dlyFlame = -1;
numFlame = 0;
tFlame = 120;
dsFlame = ds_list_create();
ds_list_add(dsFlame, 20);
ds_list_add(dsFlame, 90);
ds_list_add(dsFlame, 180);
scrShuffle(dsFlame);
yy = y;
sine = 90;
ySine = 0;
sineMod = 0;
headPos = 0;
headPosPre = 0;
xPos[4] = x - 40;
yPos[4] = y + 40;
xPos[3] = x - 24;
yPos[3] = y - 8;
xPos[2] = x - 24;
yPos[2] = y - 24;
xPos[1] = x - 40;
yPos[1] = y - 8;
xPos[0] = x - 40;
yPos[0] = y - 24;
x = room_width + 16;

for (var i = 0; i < 6; i++)
{
    neck[i] = instance_create(x + 8, y + 8, o46_eDinolordNeck);
    neck[i].num = i;
    neck[i].depth = depth + i;
}

body = instance_create(x, y, o46_eDinolordBody);
body.image_speed = 0.25;
body.depth = depth + 10;
