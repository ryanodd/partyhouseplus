event_inherited();
pos = 2;
xsp = 0;
acc = 0.02;
ySin = 270;
xHead[0] = -28;
yHead[0] = -20;
xHead[1] = 0;
yHead[1] = -28;
xHead[2] = 28;
yHead[2] = -20;

for (var i = 0; i < 3; i++)
{
    head[i] = instance_create(x + xHead[i], y + yHead[i], o24_eTriyeHead);
    head[i].num = i;
    head[i].ysin = 90 * i;
}

spawner = -4;
dangerous = false;
invincible = 2;
soulDestroy = false;
mask_index = s24_eBullet10;
depth = 60;
