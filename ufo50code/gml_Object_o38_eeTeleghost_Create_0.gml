event_inherited();
life = -1;
damageValue = 0;
immobile = 2;
deletable = true;
state = 0;
active = true;
dir = 0;
tAnim = 0;
img = 3;
img2 = 0;
step = 2;
sine = 90;
ysin = 0;
pos = 4;
posPre = pos;
xoff = 0;
yoff = 0;
xpos[0] = -16;
ypos[0] = -16;
xpos[1] = 0;
ypos[1] = -16;
xpos[2] = 16;
ypos[2] = -16;
xpos[3] = -16;
ypos[3] = 0;
xpos[4] = 0;
ypos[4] = 0;
xpos[5] = 16;
ypos[5] = 0;
xpos[6] = -16;
ypos[6] = 16;
xpos[7] = 0;
ypos[7] = 16;
xpos[8] = 16;
ypos[8] = 16;

for (var i = 0; i < 9; i++)
{
    if (!place_meeting(x + xpos[i], y + ypos[i], oBlockPar))
        posValid[i] = true;
    else
        posValid[i] = false;
}

image_speed = 0;
