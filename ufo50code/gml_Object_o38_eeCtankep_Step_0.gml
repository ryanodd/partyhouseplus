event_inherited();

if (!init)
{
    if (place_meeting(x - 16, y, oBlockPar))
    {
        x -= 8;
        dir = 0;
    }
    else if (place_meeting(x + 16, y, oBlockPar))
    {
        x += 8;
        dir = 180;
        face = -1;
    }
    else if (place_meeting(x, y - 16, oBlockPar))
    {
        y -= 8;
        dir = 270;
    }
    else
    {
        y += 8;
        dir = 90;
    }
    
    pdir = dir;
    xx = x;
    yy = y;
    xaim = x;
    yaim = y;
    xroot = x;
    yroot = y;
    t = round((((x - 8) % 128) / 16) * 15);
    
    for (var i = 0; i < 4; i++)
    {
        xbody[i] = x;
        ybody[i] = y;
    }
    
    visible = true;
    init = true;
    exit;
}

if (!active)
    exit;

t++;

if (t < 250 && (t % 15) == 0)
{
    if (instance_exists(oPlayer) && scrOnScreenEx(16))
    {
        var xrand = scrIRandomRange(-8, 8);
        var yrand = scrIRandomRange(-8, 8);
        siz = point_distance(x, y, oPlayer.x + xrand, oPlayer.y + yrand) * 0.3;
        siz = clamp(siz, 8, 28);
        pdir = point_direction(x, y, oPlayer.x + xrand, oPlayer.y + yrand);
        pdir = scrWrap(pdir, 360);
        xaim = xroot + lengthdir_x(siz, pdir);
        yaim = yroot + lengthdir_y(siz, pdir);
        
        if (dir == 0)
            xaim = clamp(xaim, xroot + 12, xroot + 40);
        else if (dir == 90)
            yaim = clamp(yaim, yroot - 40, yroot - 12);
        else if (dir == 180)
            xaim = clamp(xaim, xroot - 40, xroot - 12);
        else if (dir == 270)
            yaim = clamp(yaim, yroot + 12, yroot + 40);
        
        if (t >= 45)
        {
            if (pdir < 22.5)
            {
                image_index = 0;
                face = 1;
                yface = 1;
            }
            else if (pdir < 67.5)
            {
                image_index = 1;
                face = 1;
                yface = 1;
            }
            else if (pdir < 112.5)
            {
                image_index = 2;
                face = 1;
                yface = 1;
            }
            else if (pdir < 157.5)
            {
                image_index = 1;
                face = -1;
                yface = 1;
            }
            else if (pdir < 202.5)
            {
                image_index = 0;
                face = -1;
                yface = 1;
            }
            else if (pdir < 247.5)
            {
                image_index = 1;
                face = -1;
                yface = -1;
            }
            else if (pdir < 292.5)
            {
                image_index = 2;
                face = 1;
                yface = -1;
            }
            else if (pdir < 337.5)
            {
                image_index = 1;
                face = 1;
                yface = -1;
            }
            else
            {
                image_index = 0;
                face = 1;
                yface = 1;
            }
        }
    }
}

if (t >= 250)
{
    pp = round(pdir / 15) * 15;
    xshot = round(x + lengthdir_x(8, pp));
    yshot = round(y + lengthdir_y(8, pp));
}

if (t >= 270)
{
    t = 0;
    
    if (verify(oPlayer) && instance_number(o38_Bullet10) < 4 && scrOnScreenEx(16))
    {
        with (o38_Mas)
            scrSfx(soundCtankepShoot, 50, false, false);
        
        var b = instance_create(xshot, yshot, o38_Bullet10);
        b.speed = 2/3;
        b.direction = pp;
        b.depth = depth - 1;
        b.t = 60;
        xsp += lengthdir_x(2, pp + 180);
        ysp += lengthdir_y(2, pp + 180);
    }
}

if (abs(xsp) > 0.5)
    xsp *= 0.8;

if (abs(ysp) > 0.5)
    ysp *= 0.8;

if (abs(x - xaim) < 2)
{
    if (abs(xsp) > 0.01)
        xsp *= 0.9;
    else
        xsp = 0;
}
else if (x < xaim)
{
    if (xsp < 0.5)
        xsp += 0.02;
}
else if (x > xaim)
{
    if (xsp > -0.5)
        xsp -= 0.02;
}

if (abs(y - yaim) < 2)
{
    if (abs(ysp) > 0.01)
        ysp *= 0.9;
    else
        ysp = 0;
}
else if (y < yaim)
{
    if (ysp < 0.5)
        ysp += 0.02;
}
else if (y > yaim)
{
    if (ysp > -0.5)
        ysp -= 0.02;
}

sine += 3;

if (sine >= 360)
    sine -= 360;

if (dir == 0 || dir == 180)
    ysp += (dsin(sine) * 0.015);
else
    xsp += (dsin(sine) * 0.015);

xx += xsp;
yy += ysp;
x = round(xx);
y = round(yy);

for (var i = 0; i < 4; i++)
{
    xbody[i] = round(lerp(xroot, x, i * 0.25));
    ybody[i] = round(lerp(yroot, y, i * 0.25));
    
    if ((dir % 180) == 0)
        ybody[i] = lerp(yroot, ybody[i], (i + 1) * 0.2);
    else
        xbody[i] = lerp(xroot, xbody[i], (i + 1) * 0.2);
}
