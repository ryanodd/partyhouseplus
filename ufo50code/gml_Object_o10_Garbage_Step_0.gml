if (global.textboxExists)
    exit;

if (bump > 0)
{
    bump--;
    speed *= 0.9;
    moveCount = moveCountMax;
    
    if (instance_place(x + hspeed, y, obj_floor))
        hspeed = 0;
    
    if (instance_place(x, y + vspeed, obj_floor))
        vspeed = 0;
    
    yy = y;
    exit;
}

ysin -= 4;

if (ysin < 0)
    ysin += 360;

ys += (dsin(ysin) * 0.15);
y = yy + floor(ys);

if (moveCount > 0)
{
    moveCount--;
}
else
{
    if (scrIRandomRange(1, 2) == 1)
        hspeed = -0.05;
    else
        hspeed = 0.05;
    
    moveCount = moveCountMax;
}

if (instance_place(x + hspeed, y, obj_floor))
    hspeed = 0;

if (instance_place(x, y + vspeed, obj_floor))
    vspeed = 0;

if (place_meeting(x, y, o10_bgSurface))
{
    instance_create(x + 8, y + 8, oFX_WhiteBall);
    instance_destroy();
}
