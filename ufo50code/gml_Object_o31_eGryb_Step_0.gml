var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
depth = -(y - _yview);

if (!init)
{
    for (var i = 0; i < 5; i++)
    {
        tail[i] = instance_create(x, y, o31_eGrybBody);
        
        if (i > 3)
            tail[i].sprite_index = s31_eGrybBody3;
        else if (i > 1)
            tail[i].sprite_index = s31_eGrybBody2;
    }
    
    init = true;
}

if (state == 50)
{
    t = ++t % 120;
    
    if (t == 0)
        state = 0;
}

if (state == 0)
{
    if (_yview == 448)
    {
        xx += 1.5;
        
        if (x >= (_xview + 80))
        {
            runIn = false;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (t++ >= 210)
    {
        t = scrIRandom(3) * 60;
        turn *= -1;
        turnStr = scrRandomRange(0.5, 2);
    }
    
    dir += (turn * turnStr);
    dir = scrWrap(dir, 360);
    sine = scrWrap(sine + 4, 360);
    spd += (dsin(sine) * 0.03);
    var ddir = scrQuantize(dir, 10);
    var xsp = lengthdir_x(spd, ddir);
    var ysp = lengthdir_y(spd, ddir);
    
    if (!place_meeting(xx + xsp, y, oBlockPar) && (xx + xsp) >= (_xview + 48 + 24) && (xx + xsp) <= ((_xview + 384) - 48 - 24))
    {
        xx += xsp;
    }
    else
    {
        xsp *= -1;
        dir = point_direction(x, y, x + xsp, y + ysp);
        dir = scrWrap(dir, 360);
    }
    
    if (!place_meeting(x, yy + ysp, oBlockPar) && (yy + ysp) >= (_yview + 24) && (yy + ysp) <= (_yview + 216))
    {
        yy += ysp;
    }
    else
    {
        ysp *= -1;
        dir = point_direction(x, y, x + xsp, y + ysp);
        dir = scrWrap(dir, 360);
    }
}

x = round(xx);
y = round(yy);

for (var i = 40; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = x;
yt[0] = y;

for (var i = 0; i < 5; i++)
{
    if (instance_exists(tail[i]))
    {
        var ii = (i + 1) * 8;
        tail[i].x = xt[ii];
        tail[i].y = yt[ii];
        tail[i].depth = depth + i;
    }
}

var _xTailTip = xt[40];
var _yTailTip = yt[40];
var sx = scrQuantize(_xTailTip - 8, 16);
var sy = scrQuantize(_yTailTip - 8, 16);

if (!position_meeting(sx + 8, sy + 8, o31_Slime))
    instance_create(sx, sy, o31_Slime);

if (shotState == 0)
{
    tShot = ++tShot % 150;
    
    if (tShot == 0)
        shotState = 1;
}
else if (shotState == 1)
{
    tShot = ++tShot % 30;
    
    if (tShot == 0)
    {
        var p = scr31_pFind(_xTailTip, _yTailTip, 0);
        
        if (p != -1)
        {
            with (o31_Mas)
                scrSfx(soundGrybShoot, 50, false, false);
            
            var sdir = point_direction(_xTailTip, _yTailTip, p.x, p.y - 8);
            sdir = scrQuantize(sdir, 30);
            var b = instance_create(_xTailTip, _yTailTip, o31_eBullet2);
            b.direction = sdir;
            b.speed = 2;
        }
        
        shotState = 0;
    }
}

if (dir < 22.5)
{
    image_index = 2;
    face = 1;
}
else if (dir < 67.5)
{
    image_index = 3;
    face = 1;
}
else if (dir < 112.5)
{
    image_index = 4;
    face = -1;
}
else if (dir < 157.5)
{
    image_index = 3;
    face = -1;
}
else if (dir < 202.5)
{
    image_index = 2;
    face = -1;
}
else if (dir < 247.5)
{
    image_index = 1;
    face = -1;
}
else if (dir < 292.5)
{
    image_index = 0;
    face = 1;
}
else if (dir < 337.5)
{
    image_index = 1;
    face = 1;
}
else
{
    image_index = 2;
    face = 1;
}

with (tail[4])
{
    var p = scr31_pFind(x, y, 0);
    
    if (p != -1)
    {
        var dirc = point_direction(x, y, p.x, p.y);
        
        if (dirc < 22.5)
        {
            image_index = 2;
            face = 1;
        }
        else if (dirc < 67.5)
        {
            image_index = 3;
            face = 1;
        }
        else if (dirc < 112.5)
        {
            image_index = 4;
            face = -1;
        }
        else if (dirc < 157.5)
        {
            image_index = 3;
            face = -1;
        }
        else if (dirc < 202.5)
        {
            image_index = 2;
            face = -1;
        }
        else if (dirc < 247.5)
        {
            image_index = 1;
            face = -1;
        }
        else if (dirc < 292.5)
        {
            image_index = 0;
            face = 1;
        }
        else if (dirc < 337.5)
        {
            image_index = 1;
            face = 1;
        }
        else
        {
            image_index = 2;
            face = 1;
        }
    }
}
