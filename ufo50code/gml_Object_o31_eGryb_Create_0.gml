event_inherited();
life = 80;
dropRate = 0;
stunnable = false;
bossType = true;
runIn = true;
state = 50;
x = 0;
y = 560;
xx = x;
yy = y;
dir = 0;
spd = 1.5;
turn = 1;
turnStr = 1;
sine = 90;
init = false;

for (var i = 0; i < 40; i++)
{
    xt[i] = x;
    yt[i] = y;
}

for (var i = 0; i < 5; i++)
    tail[i] = -4;

tShot = -300;
shotState = 0;
