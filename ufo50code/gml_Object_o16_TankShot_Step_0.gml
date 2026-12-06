if (!init)
{
    speed = 8;
    init = true;
}

if (speed > 4)
{
    speed *= 0.9;
    speed = max(4, speed);
}

xTile[0] = (floor(x / 16) * 16) + 8;
yTile[0] = (floor(y / 16) * 16) + 8;

if (direction == 0)
{
    xTile[1] = xTile[0] + 16;
    yTile[1] = yTile[0];
    xTile[2] = xTile[0] + 16;
    yTile[2] = yTile[0] - 16;
}
else if (direction == 45)
{
    xTile[1] = xTile[0] + 16;
    yTile[1] = yTile[0] - 16;
    xTile[2] = xTile[0] + 16;
    yTile[2] = yTile[0];
    xTile[3] = xTile[0];
    yTile[3] = yTile[0] - 16;
}
else if (direction == 90)
{
    xTile[1] = xTile[0];
    yTile[1] = yTile[0] - 16;
    xTile[2] = xTile[0] - 16;
    yTile[2] = yTile[0] - 16;
}
else if (direction == 135)
{
    xTile[1] = xTile[0] - 16;
    yTile[1] = yTile[0] - 16;
    xTile[2] = xTile[0];
    yTile[2] = yTile[0] - 16;
    xTile[3] = xTile[0] - 16;
    yTile[3] = yTile[0];
}
else if (direction == 180)
{
    xTile[1] = xTile[0] - 16;
    yTile[1] = yTile[0];
    xTile[2] = xTile[0] - 16;
    yTile[2] = yTile[0] - 16;
}
else if (direction == 225)
{
    xTile[1] = xTile[0] - 16;
    yTile[1] = yTile[0] + 16;
    xTile[2] = xTile[0] - 16;
    yTile[2] = yTile[0];
    xTile[3] = xTile[0];
    yTile[3] = yTile[0] + 16;
}
else if (direction == 270)
{
    xTile[1] = xTile[0];
    yTile[1] = yTile[0] + 16;
    xTile[2] = xTile[0] - 16;
    yTile[2] = yTile[0] + 16;
}
else if (direction == 315)
{
    xTile[1] = xTile[0] + 16;
    yTile[1] = yTile[0] + 16;
    xTile[2] = xTile[0];
    yTile[2] = yTile[0] + 16;
    xTile[3] = xTile[0] + 16;
    yTile[3] = yTile[0];
}

var enemy = collision_rectangle(xTile[0] - 12, yTile[0] - 12, xTile[0] + 12, yTile[0] + 12, o16_eSpider, false, false);

if (instance_exists(enemy))
{
    with (enemy)
        var lmin = scr16_eDamage(1);
    
    if (instance_exists(enemy))
        scrFX(s16_FxShot, 1, other.x, other.y);
    
    instance_destroy();
    exit;
}

enemy = collision_rectangle(xTile[0] - 6, yTile[0] - 6, xTile[0] + 6, yTile[0] + 6, oEnemy, false, false);

if (instance_exists(enemy))
{
    var lmin;
    
    with (enemy)
        lmin = scr16_eDamage(1);
    
    if (instance_exists(enemy))
    {
        if (lmin != 0)
            scrFX(s16_FxShot, 1, other.x, other.y);
        else
            scrFX(s16_FxInv, 1, other.x, other.y);
    }
    
    instance_destroy();
    exit;
}

var appearBlock = instance_place(xTile[0], yTile[0], o16_AppearBlock);

if (instance_exists(appearBlock))
{
    if (appearBlock.state == 0)
    {
        with (o16_Mas)
            scrSfx(soundAppearBlock, 50);
        
        with (appearBlock)
        {
            instance_create(x, y, o16_AppearBlockSolid);
            instance_destroy();
        }
        
        instance_destroy();
        exit;
    }
}

if ((direction % 90) == 0)
{
    if (((direction == 90 || direction == 270) && (x % 16) == 0) || ((direction == 0 || direction == 180) && (y % 16) == 0))
    {
        if (instance_place(xTile[2], yTile[2], oBlockPar) && !instance_place(xTile[2], yTile[2], o16_SoftplatA) && !instance_place(xTile[2], yTile[2], o16_SoftplatB) && point_distance(x, y, xTile[2], yTile[2]) <= 16)
        {
            xCollision = xTile[2];
            yCollision = yTile[2];
            event_user(0);
            instance_destroy();
            exit;
        }
    }
    
    if (instance_place(xTile[1], yTile[1], oBlockPar) && !instance_place(xTile[1], yTile[1], o16_SoftplatA) && !instance_place(xTile[1], yTile[1], o16_SoftplatB) && point_distance(x, y, xTile[1], yTile[1]) <= 16)
    {
        xCollision = xTile[1];
        yCollision = yTile[1];
        event_user(0);
        instance_destroy();
        exit;
    }
}
else
{
    if (instance_place(xTile[2], yTile[2], oBlockPar) && point_distance(x, y, xTile[2], yTile[2]) <= 16)
    {
        xCollision = xTile[2];
        yCollision = yTile[2];
        event_user(0);
        instance_destroy();
        exit;
    }
    
    if (instance_place(xTile[3], yTile[3], oBlockPar) && point_distance(x, y, xTile[3], yTile[3]) <= 16)
    {
        xCollision = xTile[3];
        yCollision = yTile[3];
        event_user(0);
        instance_destroy();
        exit;
    }
    
    if (instance_place(xTile[1], yTile[1], oBlockPar) && point_distance(x, y, xTile[1], yTile[1]) <= 16)
    {
        xCollision = xTile[1];
        yCollision = yTile[1];
        event_user(0);
        instance_destroy();
        exit;
    }
}

if (!scrOnScreenEx(32))
    instance_destroy();
