event_inherited();

if (!active)
    exit;

if (state == 0)
{
    var _wake = false;
    
    if (life < 2)
        _wake = true;
    
    if (verify(oPlayer))
    {
        if (point_distance(x, y, oPlayer.x, oPlayer.y) < 48 || _wake)
        {
            if (x < oPlayer.x)
                face = 1;
            else
                face = -1;
            
            dirAim = point_direction(x, y, oPlayer.x, oPlayer.y);
            dir = round(dirAim / 15) * 15;
            _wake = true;
        }
    }
    
    if (_wake)
    {
        with (o38_Mas)
            scrSfx(soundFakestarWake[scrChoose(0, 1)], 50, false, false);
        
        sprite_index = s38_eFakestar2;
        image_index = 0;
        image_speed = 0;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 8)
    {
        t = 0;
        image_index++;
        
        if (image_index == 2)
            state = 2;
    }
}
else if (state == 2)
{
    if (!recoil)
    {
        if (life < 2 && verify(oPlayer))
        {
            recoil = true;
            tt = 0;
            ram = false;
            dir = round(point_direction(oPlayer.x, oPlayer.y, x, y) / 15) * 15;
        }
    }
    
    if (t++ == 8)
    {
        t = 0;
        
        if (image_index == 2)
            image_index = 3;
        else
            image_index = 2;
        
        if (verify(oPlayer))
        {
            if (x < oPlayer.x)
                face = 1;
            else
                face = -1;
            
            dirAim = point_direction(x, y, oPlayer.x, oPlayer.y);
            var angd = scrAngleDiff(dirAim, dir);
            
            if (abs(angd) >= 15)
            {
                if (angd < 0)
                    dir -= 15;
                else
                    dir += 15;
                
                dir = scrWrap(dir, 360);
            }
        }
    }
    
    if (!ram)
    {
        if (tt++ == 180)
        {
            with (o38_Mas)
                scrSfx(soundFakestarDash, 50, false, false);
            
            tt = 0;
            ram = true;
        }
    }
    else
    {
        xx += lengthdir_x(0.7, dirAim);
        yy += lengthdir_y(0.7, dirAim);
        
        if (tt++ == 60)
        {
            tt = 0;
            ram = false;
        }
    }
    
    if (spd < 0.7)
    {
        spd += 0.025;
        spd = min(spd, 0.7);
    }
    
    xx += lengthdir_x(spd, dir);
    yy += lengthdir_y(spd, dir);
    x = round(xx);
    y = round(yy);
}
