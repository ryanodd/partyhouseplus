event_inherited();
depth = 15;
life = 50;
coinValue = 10;
dAnim = 15;
tt = 0;
hdir = scrChoose(-1, 1);
sine = 90;

for (var i = 5; i >= 0; i--)
{
    pdir[i] = 270;
    prot[i] = 270;
    pimg[i] = 0;
}

px[5] = 18;
py[5] = 3;
px[4] = 12;
py[4] = 8;
px[3] = 5;
py[3] = 11;
px[2] = -5;
py[2] = 11;
px[1] = -12;
py[1] = 8;
px[0] = -18;
py[0] = 3;
tDeath = 0;
stateDeath = 0;
image_speed = 1/15;
