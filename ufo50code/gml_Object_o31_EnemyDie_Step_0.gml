if (dad == -4)
{
    instance_destroy();
    exit;
}

t++;

if (dad == o31_eGoon || dad == o31_eGrunt)
{
    if (state == 0)
    {
        if (t == 15)
            image_index = 1;
        
        ysp += 0.1;
        y += ysp;
        
        if (y >= ys)
        {
            y = ys;
            image_index = 2;
            
            if (ysp > 0.5)
            {
                ysp = -ysp * 0.5;
                xsp *= 0.5;
            }
            else
            {
                state++;
            }
        }
        
        var xt = x + (xsp * face);
        
        if (!place_meeting(xt, ys, oBlockPar) && scr31_OnScreen(16, xt, y))
            x = xt;
    }
    
    if (t >= 90)
    {
        scr31_CardDrop(x + xCenter, y + yCenter, dropRate);
        instance_destroy();
    }
    
    exit;
}

if (dad == o31_eSniper)
{
    if (t >= 60)
        instance_destroy();
    
    exit;
}

if (dad == o31_eWarg || dad == o31_eWargB)
{
    y += 0.15;
    
    if (t >= 40)
        instance_destroy();
    
    exit;
}

if (dad == o31_eGnome || dad == o31_eGnomeH || dad == o31_eGnomeG)
{
    ysp += 0.1;
    var xt = x - face;
    var yt = y + ysp;
    
    if (!place_meeting(xt, yt, oBlockPar))
    {
        if (!place_meeting(xt, yt, oBlockPar) && xt > (camera_get_view_x(view_get_camera(0)) + 64) && xt < ((camera_get_view_x(view_get_camera(0)) + 384) - 64))
        {
            x = xt;
            y = yt;
        }
    }
    
    if (t >= 20)
    {
        var fx = scrFX(s31_FxExplosion1, 1/3, x, y);
        fx.depth = -10;
        var fxdir = scrIRandomRange(0, 23) * 15;
        
        for (var i = 0; i < 3; i++)
        {
            fxdir += 120;
            fx = instance_create(x + lengthdir_x(12, fxdir), y + lengthdir_y(12, fxdir), o31_FxStar);
            fx.depth = -11;
            fx.direction = fxdir;
            fx.speed = 4;
            fx.t = i;
        }
        
        scr31_CardDrop(x, y + 16, dropRate);
        instance_destroy();
    }
    
    exit;
}

if (dad == o31_eDashi)
{
    if ((t % 9) == 0)
    {
        var fx = scrFX(s31_FxSmoke, 1/3, x + scrIRandomRange(-8, 8), y - 8);
        fx.depth = depth - 1;
    }
    
    if (t >= 90)
    {
        scr31_CardDrop(x, y + 8, dropRate);
        instance_destroy();
    }
    
    exit;
}

if (dad == o31_eCrabber)
{
    if (yOff < 0)
        yOff = ceil(yOff * 0.5);
    
    if (t < 40)
    {
        if ((t % 8) == 0)
            face *= -1;
    }
    
    if (t >= 90)
    {
        scr31_CardDrop(x, y + 8, dropRate);
        instance_destroy();
    }
    
    exit;
}

if (dad == o31_eSeeker)
{
    if ((t % 9) == 0)
    {
        var fx = scrFX(s31_FxSmoke, 1/3, x + scrIRandomRange(-8, 8), y - 4);
        fx.depth = depth - 1;
    }
    
    if (t >= 90)
    {
        scr31_CardDrop(x, y + 16, dropRate);
        instance_destroy();
    }
    
    exit;
}

if (dad == o31_eWorm)
{
    t -= 2;
    
    if (t <= 0)
    {
        if (num == 0 || num == 2 || (num == 4 && scr31_OnScreen()))
        {
            var w = instance_create(x, y, o31_eWorm);
            
            with (w)
            {
                miniworm = true;
                sprite_index = s31_eWormMini;
                spd = 2;
                spdNorm = 1.3;
                tTrack = 6;
                siz = 3;
                wiggle = 6;
                tailSpread = 5;
                runIn = false;
                burrow = false;
                dangerous = true;
                life = 1;
                dropRate = 30;
                dir = (dir + 60) - (120 * other.num);
                tDust = 999;
                tInv = 20;
                invincible = 2;
                deathAnim = 1;
            }
        }
        
        var fx = scrFX(s31_FxExplosion2, 0.25, x, y);
        fx.depth = depth;
        instance_destroy();
    }
    
    exit;
}

if (dad == o31_eSlimer)
{
    if (t >= 60)
    {
        scr31_CardDrop(x, y, dropRate);
        instance_destroy();
    }
    
    exit;
}
