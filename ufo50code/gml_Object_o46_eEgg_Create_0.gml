event_inherited();
autoControl = false;
lifeMax = 160;

if (global.numPlayers == 2)
    lifeMax = floor(lifeMax * 1.25);

life = lifeMax;
worth = 0;
bonusTimer = 3600;
photoType = 9;
invincible = 3;
face = -1;
ySpeed = 0;
bounce = 0;
yOrig = y;
xOrig = x;
shellYOff[0] = -14;
shellYOff[1] = 7;

for (var i = 0; i < 2; i++)
{
    shell[i] = instance_create(x, y + shellYOff[i], o46_eEggShell);
    shell[i].image_index = i;
    shell[i].dad = id;
    shell[i].popin = true;
}

open = 0;
ySpeedShell = 0;
yShell = 0;
tBean = 60;
tFire = 0;
tFire2 = 0;
popin = true;
tDraw = 0;
image_speed = 0.2;
depth = 1;
