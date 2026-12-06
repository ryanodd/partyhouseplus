if (acc < 0.8)
    acc += 0.001;
else
    acc = 0.8;

if (instance_exists(oPlayer))
{
    xAim = oPlayer.x + lengthdir_x(32, aimOff);
    yAim = oPlayer.y + lengthdir_y(32, aimOff);
    
    if (x < xAim)
    {
        if (xsp < msp)
            xsp += acc;
        else
            xsp = msp;
    }
    else if (x > xAim)
    {
        if (xsp > -msp)
            xsp -= acc;
        else
            xsp = -msp;
    }
    
    if (y < yAim)
    {
        if (ysp < msp)
            ysp += acc;
        else
            ysp = msp;
    }
    else if (y > yAim)
    {
        if (ysp > -msp)
            ysp -= acc;
        else
            ysp = -msp;
    }
}

x += xsp;
y += ysp;
x = clamp(x, 12, 180);
y = clamp(y, 12, 116);
z -= 0.5;

if (z <= 0)
{
    with (o08_Mas)
        scrSfx(soundEnemyDetonate, 65, false);
    
    var bdir = scrIRandom(7) * 45;
    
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
    var j = 7 * (i + 1);
    tail[i].x = xTail[j];
    tail[i].y = yTail[j];
    tail[i].z = zTail[j];
}

event_inherited();
