xOff[0] += 2;
xOff[1] += 1;
xOff[2] += 0.5;

if (xOff[0] > 15)
    xOff[0] -= 16;

if (xOff[1] > 15)
    xOff[1] -= 16;

if (xOff[2] > 15)
    xOff[2] -= 16;

with (oEnemy)
{
    if (photoed && photoType != 9)
        x -= 1.5;
}

with (o46_pPhotoBomb)
    x -= 1.5;

with (o46_PhotoJuice)
    x -= 1.5;
