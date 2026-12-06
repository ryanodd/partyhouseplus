if (state == 0)
{
    if (!mov)
    {
        if (tt++ == 18)
        {
            tt = 0;
            direction = scrChoose(0, 90, 180, 270);
            
            if (x == 16 && direction == 180)
                direction = 0;
            else if (x == 176 && direction == 0)
                direction = 180;
            else if (y == 16 && direction == 90)
                direction = 270;
            else if (y == 112 && direction == 270)
                direction = 90;
            
            speed = 2;
            mov = true;
        }
    }
    else if (tt++ == 15)
    {
        tt = 0;
        speed = 0;
        mov = false;
    }
    
    z -= 0.5;
}

for (var i = 15; i > 0; i--)
{
    xTail[i] = xTail[i - 1];
    yTail[i] = yTail[i - 1];
    zTail[i] = zTail[i - 1];
}

xTail[0] = x;
yTail[0] = y;
zTail[0] = z;

for (var i = 0; i < 2; i++)
{
    tail[i].x = xTail[7 * (i + 1)];
    tail[i].y = yTail[7 * (i + 1)];
    tail[i].z = zTail[7 * (i + 1)];
}

if (z <= 0)
{
    with (o08_Mas)
        scrSfx(soundEnemyDetonate, 65, false);
    
    var bdir = scrIRandomRange(0, 7) * 45;
    
    for (var i = 0; i < 3; i++)
    {
        var bbdir = bdir + (120 * i);
        var _x = x + lengthdir_x(8, bbdir);
        var _y = y + lengthdir_y(8, bbdir);
        var bul = instance_create(_x, _y, o08_fBul03);
        bul.direction = bbdir;
    }
    
    var fx = instance_create(xP, yP, oFx2);
    fx.sprite_index = sWCircle;
    fx.image_index = 0;
    fx.depth = -10;
    
    for (var i = 0; i < 2; i++)
    {
        with (tail[i])
            instance_destroy();
    }
    
    instance_destroy();
    exit;
}

event_inherited();
