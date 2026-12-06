depth = -((y + 28) - camera_get_view_y(view_get_camera(0)));

if (state == 0)
{
    if (!init)
    {
        if (mode == 0)
        {
            sideS = 1;
            sideR = -1;
        }
        else if (mode == 1)
        {
            sideS = -1;
            sideR = 1;
        }
        else if (mode == 2)
        {
            sideS = 1;
            sideR = 1;
        }
        else if (mode == 3)
        {
            sideS = -1;
            sideR = -1;
        }
        
        rot = 90 + (90 * sideS);
        pdir = scrWrap(rot + 180, 360);
        init = true;
    }
    
    if (enterOff > 0.5)
        enterOff *= 0.95;
    else
        enterOff = 0;
    
    if (spd > 1.5)
        spd -= 0.01;
    
    rot += (spd * sideR);
    rot = scrWrap(rot, 360);
    xx = camera_get_view_x(view_get_camera(0)) + 192 + lengthdir_x(88 + enterOff, rot);
    yy = camera_get_view_y(view_get_camera(0)) + 112 + lengthdir_y(88, rot);
    
    if (enterOff > 0)
        yy = lerp(yy, camera_get_view_y(view_get_camera(0)) + 112 + (88 * sideR * sideS), min(enterOff / 24, 1));
    
    x = round(xx);
    y = round(yy);
    
    if (step < 4)
    {
        if (t++ == 85)
        {
            t -= 16;
            step++;
            
            if (step == 4)
                t = scrChoose(-40, -20, 0, 20, 40);
            
            p = scr31_pFind(x, y, 0);
            
            if (p != -1)
            {
                var _dir = point_direction(x, y, p.x, p.y - 8);
                _dir = scrQuantize(_dir, 5);
                var bomb = instance_create(x, y, o31_eBombo);
                bomb.direction = _dir;
            }
        }
    }
    else if (t++ == 180)
    {
        t = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 30)
    {
        sideR = scrChoose(-1, 1);
        t = 0;
        xc = round(x + lengthdir_x(10, pdir));
        yc = round(y + lengthdir_y(10, pdir));
        image_speed = 1/3;
        image_index = floor(image_index);
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ == 30)
    {
        t = scrChoose(-20, 0, 20);
        p = scr31_pFind(x, y, 0);
        
        if (p != -1)
        {
            with (o31_Mas)
                scrSfx(soundWargShoot, 50, false, false);
            
            var _dir = point_direction(xc, yc, p.x, p.y - 8);
            _dir = scrQuantize(_dir, 10);
            
            for (var i = -1; i < 2; i += 2)
            {
                var bul = instance_create(xc, yc, o31_eBullet5);
                bul.side = i;
                bul.dir = _dir;
            }
        }
        
        image_speed = 0.2;
        image_index = floor(image_index);
        state = 0;
    }
}

var p = scr31_pFind(x, y, 0);

if (p != -1)
    pdir = round(point_direction(x, y, p.x, oPlayer.y - 8));

var _cardinal = scr31_WeightedDirection(pdir);

if (_cardinal == 0)
    sprite_index = s31_eWargSide;
else if (_cardinal == 1)
    sprite_index = s31_eWargBack;
else if (_cardinal == 2)
    sprite_index = s31_eWargSide;
else if (_cardinal == 3)
    sprite_index = s31_eWargFront;

if (_cardinal == 2)
    face = -1;
else
    face = 1;

for (var i = 10; i > 0; i--)
{
    xo[i] = xo[i - 1];
    yo[i] = yo[i - 1];
}

xo[0] = x;
yo[0] = y;
