event_inherited();
life = -1;
damageValue = 0;
dAnim = 13;
deletable = true;
state = 0;
active = true;
dir = scrIRandomRange(0, 7) * 45;
var rdir = round(dir / 45);

if (rdir == 0)
{
    image_index = 2;
    face = 1;
}
else if (rdir == 1)
{
    image_index = 3;
    face = 1;
}
else if (rdir == 2)
{
    image_index = 4;
    face = 1;
}
else if (rdir == 3)
{
    image_index = 3;
    face = -1;
}
else if (rdir == 4)
{
    image_index = 2;
    face = -1;
}
else if (rdir == 5)
{
    image_index = 1;
    face = -1;
}
else if (rdir == 6)
{
    image_index = 0;
    face = 1;
}
else
{
    image_index = 1;
    face = 1;
}

sine = scrChoose(90, 270);
sineSpd = scrChoose(1, 3, 5);
sineModOn = true;

for (var i = 0; i <= 15; i++)
{
    xb[i] = x;
    yb[i] = y;
}

for (var i = 0; i < 3; i++)
    body[i] = -4;

image_speed = 0;
