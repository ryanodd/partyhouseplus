event_inherited();
activeState = STATE_FROZEN_ACTIVE;
dir = 45 * scrIRandomRange(0, 7);
xx = x;
yy = y;
spdMin = 0.8;
spdMax = 2;
spd = 0;
turn = 0;
sine = scrChoose(90, 270);

for (var i = 0; i < 2; i++)
{
    tail[i] = instance_create(x, y, o24_eSoulWormTail);
    tail[i].image_index = i;
    tail[i].depth = depth + 1 + i;
}

for (var i = 0; i <= 10; i++)
{
    xt[i] = x;
    yt[i] = y;
}

image_speed = 0;
depth = -110;
visible = true;
