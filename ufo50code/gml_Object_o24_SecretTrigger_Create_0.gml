state = 0;
t = 0;
step = 0;
flagged = false;

for (var i = 0; i < 4; i++)
{
    xOrb[i] = x + 8;
    yOrb[i] = y + 8;
    trigOrb[i] = false;
}

iOrb = 0;
spd = 6;
spd2 = 0;

for (var i = 0; i < 8; i++)
{
    type[i] = -1;
    xs[i] = 0;
    ys[i] = 0;
}

depth = -5;
