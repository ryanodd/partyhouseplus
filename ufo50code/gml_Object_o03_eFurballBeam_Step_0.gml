if (!verify(o03_eQueen))
{
    instance_destroy();
    exit;
}

if (t++ >= 3)
{
    t = 0;
    
    if (image_index == 0)
        image_index = 1;
    else
        image_index = 0;
}

if (spd < 4)
    spd = min(spd + 0.05, 4);

var dir = point_direction(x, y, o03_eQueen.x, o03_eQueen.y);
xx += lengthdir_x(spd, dir);
yy += lengthdir_y(spd, dir);
x = round(xx);
y = round(yy);
var _queen = instance_place(x, y, o03_eQueen);

if (verify(_queen))
{
    with (o03_Mas)
    {
        mute(soundFurball);
        scrSfx(soundDamage, 40);
    }
    
    with (_queen)
    {
        life--;
        rnd = 8;
        tShot = 0;
        tGulp = 0;
        dflash = 30;
        image_index = 4;
        step = 0;
        state = 10;
    }
    
    instance_destroy();
    exit;
}

for (var i = 5; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = x;
yt[0] = y;
