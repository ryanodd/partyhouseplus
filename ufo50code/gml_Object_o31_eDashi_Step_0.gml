depth = -((y + 8) - camera_get_view_y(view_get_camera(0)));

if (tStun > 0)
{
    tStun--;
    exit;
}

var xspd, yspd;

if (state == 0)
{
    var p = scr31_pFind(x, y, 0);
    
    if (p != -1)
    {
        if (point_distance(x, y, p.x, p.y - 8) < 112 || life < lifeFull)
        {
            with (o31_eDashi)
            {
                if (state == 0)
                    state = 1;
            }
        }
    }
}
else if (state == 1)
{
    var p = scr31_pFind(x, y, 0);
    
    if (p != -1)
    {
        dir = point_direction(x, y, p.x, p.y - 8);
        dir = scrQuantize(dir, 15);
        dir = scrWrap(dir, 360);
        var _cardinal = scr31_WeightedDirection(dir);
        
        if (_cardinal == 0)
            image_index = 3;
        else if (_cardinal == 1)
            image_index = 2;
        else if (_cardinal == 2)
            image_index = 3;
        else if (_cardinal == 3)
            image_index = 1;
        
        if (_cardinal == 2)
            face = -1;
        else
            face = 1;
        
        spd = 8;
        state = 10;
    }
}
else if (state == 10)
{
    xspd = lengthdir_x(spd, dir);
    yspd = lengthdir_y(spd, dir);
    move = true;
    spd *= 0.9;
    
    if (spd < 2)
    {
        move = false;
        state++;
    }
}
else if (state == 11)
{
    t = ++t % 10;
    
    if (t == 0)
    {
        with (o31_Mas)
            scrSfx(soundDashiShoot, 50, false, false);
        
        var p = scr31_pFind(x, y, 0);
        
        if (p != -1)
        {
            dir = point_direction(x, y, p.x, p.y - 8);
            dir = scrQuantize(dir, 15);
            dir = scrWrap(dir, 360);
        }
        
        var _cardinal = scr31_WeightedDirection(dir);
        
        if (_cardinal == 0)
            image_index = 6;
        else if (_cardinal == 1)
            image_index = 5;
        else if (_cardinal == 2)
            image_index = 6;
        else if (_cardinal == 3)
            image_index = 4;
        
        if (_cardinal == 2)
            face = -1;
        else
            face = 1;
        
        adir = 90 * _cardinal;
        dir = scrWrap(dir + 180, 360);
        spd = 0.5;
        sine = 90;
        sdir = 0;
        state = 12;
    }
}
else if (state == 12)
{
    sine = scrWrap(sine + 10, 360);
    sdir += (dsin(sine) * 6);
    
    if (t++ >= 5)
    {
        t = 0;
        var fdir = adir + sdir;
        var snum = scrWrap(adir, 360) / 90;
        
        if (snum > 3)
            snum = 0;
        
        var f = instance_create(x + xShot[snum], y + yShot[snum], o31_eBullet7);
        f.direction = fdir;
        f.speed = 4;
    }
    
    xspd = lengthdir_x(spd, adir + 180);
    yspd = lengthdir_y(spd, adir + 180);
    move = true;
    spd *= 0.99;
    
    if (spd < 0.3)
    {
        t = 0;
        move = false;
        state++;
    }
}
else if (state == 13)
{
    if (t++ >= 60)
    {
        t = 0;
        var p = scr31_pFind(x, y, 0);
        
        if (p != -1)
        {
            var pdir = point_distance(x, y, p.x, p.y - 8);
            var _xAim = p.x + scrIRandomRange(-32, 32);
            var _yAim = (p.y - 8) + scrIRandomRange(-32, 32);
            dir = point_direction(x, y, _xAim, _yAim);
            dir = scrQuantize(dir, 15);
            dir = scrWrap(dir, 360);
            
            if (scrIRandomRange(0, 1) == 0)
            {
                spd = round((pdir / 112) * 8);
                spd = clamp(spd, 3, 8);
                state = 10;
            }
            else
            {
                dir += scrChoose(-90, 90);
                dir = scrWrap(dir, 360);
                spd = 3;
                state = 20;
            }
            
            var _cardinal = scr31_WeightedDirection(dir);
            
            if (_cardinal == 0)
                image_index = 3;
            else if (_cardinal == 1)
                image_index = 2;
            else if (_cardinal == 2)
                image_index = 3;
            else if (_cardinal == 3)
                image_index = 1;
            
            if (_cardinal == 2)
                face = -1;
            else
                face = 1;
        }
    }
}
else if (state == 20)
{
    xspd = lengthdir_x(spd, dir);
    yspd = lengthdir_y(spd, dir);
    move = true;
    spd *= 0.9;
    
    if (spd < 0.3)
    {
        t = 30;
        move = false;
        state = 13;
    }
}

if (move)
{
    if (!place_meeting(x + xspd, y, oBlockPar))
    {
        var _xview = camera_get_view_x(view_get_camera(0));
        
        if ((xspd < 0 && (x + xspd) > (_xview + 48 + 16)) || (xspd > 0 && (x + xspd) < ((_xview + 384) - 48 - 16)))
            x += xspd;
    }
    
    if (!place_meeting(x, y + yspd, oBlockPar))
    {
        var _yview = camera_get_view_y(view_get_camera(0));
        
        if ((yspd < 0 && (y + yspd) > (_yview + 16)) || (yspd > 0 && (y + yspd) < ((_yview + 216) - 16)))
            y += yspd;
    }
}
