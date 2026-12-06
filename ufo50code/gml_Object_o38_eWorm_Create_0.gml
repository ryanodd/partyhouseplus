event_inherited();
life = 0.1;
coinValue = 1;
dAnim = 19;
image_speed = 0;
dir = scrChoose(45, 135, 225, 315);
rot = 0;
spd = 0.5;
sine = scrChoose(90, 270);
turn = 0;
tt = 0;
img = 0;
bite = 0;
spread = 10;

for (var i = 0; i <= 100; i++)
{
    xb[i] = x;
    yb[i] = y;
}

for (var i = 0; i < 9; i++)
{
    body[i] = instance_create(x, y, o38_eWormBody);
    body[i].depth = depth + 1 + i;
    body[i].num = i;
    body[i].dad = id;
}

safetyKill = false;
