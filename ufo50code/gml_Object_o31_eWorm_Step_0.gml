var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));
depth = -(y - _yview);

if (miniworm)
{
    if (invincible != 0)
    {
        tInv--;
        
        if (tInv > 10)
            exit;
        
        if (tInv <= 0)
            invincible = 0;
    }
}

if (!init)
{
    var i = tailSpread * siz;
    
    while (i >= 0)
    {
        xt[i] = x;
        yt[i] = y;
        i--;
    }
    
    for (i = 0; i < siz; i++)
    {
        tail[i] = instance_create(x, y, o31_eWormTrail);
        tail[i].dad = id;
        
        if (miniworm)
        {
            tail[i].sprite_index = s31_eWormMini;
            tail[i].image_index = 5;
            tail[i].burrow = false;
            tail[i].invincible = 2;
            tail[i].dangerous = true;
            tail[i].dropRate = 0;
        }
    }
    
    init = true;
}

if (spd > spdNorm)
{
    spd *= 0.95;
    spd = max(spd, spdNorm);
}

if (runIn)
{
    if (scr31_OnScreen(-16, x, y, _xview, _yview))
        runIn = false;
}
else
{
    if (t++ >= tTrack && !miniworm)
    {
        t = 0;
        var p = scr31_pFind(x, y, 0);
        
        if (p != -1)
        {
            var px = clamp(p.x, _xview + 48 + 48, (_xview + 384) - 48 - 48);
            var py = clamp(p.y, _yview + 48, (_yview + 216) - 48);
            var _pdir = point_direction(x, y, px, py);
            var _turnDirection = sign(angle_difference(_pdir, dir));
            dir += (_turnDirection * 25);
            dir = scrWrap(dir, 360);
        }
    }
    
    sine = scrWrap(sine + 8, 360);
    sdir += (dsin(sine) * wiggle);
}

ddir = scrQuantize(dir + sdir, 10);
ddir = scrWrap(ddir, 360);
var xm = lengthdir_x(spd, ddir);

if (!place_meeting(xx + xm, y, oBlockPar) && !place_meeting(xx + xm, y - 16, oBlockPar) && !place_meeting(xx + xm, y, o31_Pit))
{
    xx += xm;
}
else
{
    if (!miniworm)
        dir += scrChoose(-30, 30);
    else
        dir = point_direction(0, 0, lengthdir_x(-10, dir), lengthdir_y(10, dir));
    
    dir = scrWrap(dir, 360);
    ddir = scrQuantize(dir + sdir, 10);
    ddir = scrWrap(ddir, 360);
}

var ym = lengthdir_y(spd, ddir);

if (!place_meeting(x, yy + ym, oBlockPar) && !place_meeting(x, (yy + ym) - 16, oBlockPar) && !place_meeting(x, yy + ym, o31_Pit))
{
    yy += ym;
}
else
{
    if (!miniworm)
        dir += scrChoose(-30, 30);
    else
        dir = point_direction(0, 0, lengthdir_x(10, dir), lengthdir_y(-10, dir));
    
    dir = scrWrap(dir, 360);
    ddir = scrQuantize(dir + sdir, 10);
    ddir = scrWrap(ddir, 360);
}

if (!burrow)
{
    var _screenStatic = false;
    
    with (o31_Mas)
    {
        if (cameraMode == UnknownEnum.Value_0)
            _screenStatic = true;
    }
    
    if (_screenStatic && !scr31_OnScreen(-8, x, y, _xview, _yview))
    {
        xx = clamp(xx, _xview + 48 + 8, (_xview + 384) - 48 - 8 - 1);
        yy = clamp(yy, _yview + 8, (_yview + 216) - 8 - 1);
        
        if (miniworm)
            dir = scrWrap(dir + 180, 360);
    }
}

x = round(xx);
y = round(yy);
var s = tailSpread * siz;

for (var i = s; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = x;
yt[0] = y;

for (var i = 0; i < siz; i++)
{
    if (instance_exists(tail[i]))
    {
        tail[i].x = xt[(i + 1) * tailSpread];
        tail[i].y = yt[(i + 1) * tailSpread];
        tail[i].invincible = invincible;
        tail[i].dFlash = dFlash;
    }
}

if (burrow)
{
    tDust = ++tDust % 15;
    
    if (tDust == 0)
        scrFX(s31_FxPuffB, 0.5, x + scrIRandomRange(-4, 4), y + scrIRandomRange(-4, 4));
    
    var p = scr31_pFind(x, y, 0);
    
    if (p != -1)
    {
        if (point_distance(x, y, p.x, p.y) < 128 && scr31_OnScreen(-16, x, y, _xview, _yview))
        {
            with (o31_Mas)
                scrSfx(soundWormEmerge, 50, false, false);
            
            burrow = false;
            invincible = 0;
            dangerous = true;
            xRise = round(x);
            yRise = round(y);
            var hole = scrFX(s31_Hole, 0.025, xRise, yRise);
            hole.depth = 90;
            tDust = 0;
        }
    }
}
else if (tDust++ < (6 * siz))
{
    if ((tDust % 2) == 0)
    {
        var dust = scrFX(s31_FxPuffB, 0.5, xRise, yRise);
        dust.direction = scrIRandomRange(0, 7) * 45;
        dust.speed = 1.5;
        dust.depth = depth - 50;
    }
    
    if ((tDust % 6) == 0)
    {
        with (tail[rise])
        {
            burrow = false;
            invincible = 0;
            dangerous = true;
        }
        
        rise++;
    }
}

if (dir < 22.5)
{
    img = 4;
    face = 1;
}
else if (dir < 67.5)
{
    img = 6;
    face = 1;
}
else if (dir < 112.5)
{
    img = 8;
    face = -1;
}
else if (dir < 157.5)
{
    img = 6;
    face = -1;
}
else if (dir < 202.5)
{
    img = 4;
    face = -1;
}
else if (dir < 247.5)
{
    img = 2;
    face = -1;
}
else if (dir < 292.5)
{
    img = 0;
    face = 1;
}
else if (dir < 337.5)
{
    img = 2;
    face = 1;
}
else
{
    img = 4;
    face = 1;
}

img2 = (img2 + 0.25) % 2;

if (!miniworm)
    image_index = img + floor(img2);
else
    image_index = floor(img * 0.5);

if (miniworm)
{
    if (t >= 300)
    {
        deathAnim = 0;
        event_user(EVENT_DEATH);
        exit;
    }
}

if (place_meeting(x, y, oBlockPar))
{
    deathAnim = 0;
    event_user(EVENT_DEATH);
    exit;
}

enum UnknownEnum
{
    Value_0
}
