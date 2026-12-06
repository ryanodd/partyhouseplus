var _yview = camera_get_view_y(view_get_camera(0));
depth = -((y + 24) - _yview);

if (tStun > 0)
{
    tStun--;
    exit;
}

if (state == 7)
{
    if (t++ >= 2)
    {
        t = 0;
        var _xview = camera_get_view_x(view_get_camera(0));
        var xTest = lengthdir_x(6, dir);
        var yTest = lengthdir_y(6, dir);
        image_index++;
        scrMovX(xTest);
        scrMovY(yTest);
        step++;
        
        if (step >= 4 && ((dir == 0 && x >= (_xview + 48 + 48)) || (dir == 90 && y <= ((_yview + 216) - 64)) || (dir == 180 && x <= ((_xview + 384) - 48 - 48)) || (dir == 270 && y >= (_yview + 32))))
        {
            step = 0;
            var p = scr31_pFind(x, y + 24, 0);
            
            if (p != -1)
            {
                dir = point_direction(x, y + 24, p.x, p.y);
                dir = scrQuantize(dir, 45);
                dir = scrWrap(dir, 360);
            }
            
            runIn = false;
            invincible = 0;
            state = 2;
        }
    }
}
else if (state == 0)
{
    if (t++ >= 15)
    {
        t = 0;
        
        if (instance_exists(oPlayer))
        {
            if (scrIRandomRange(0, tChance) != 0 || statep == 2)
            {
                tChance--;
                state = 1;
                statep = 1;
            }
            else
            {
                tChance = 3;
                state = 2;
                statep = 2;
            }
        }
    }
}
else if (state == 1)
{
    var p = scr31_pFind(x, y + 24, 0);
    
    if (p != -1)
    {
        if (step < 5)
        {
            if (t++ >= 5)
            {
                step++;
                t = 0;
                dir = point_direction(x, y + 24, p.x, p.y);
                dir = scrQuantize(dir, 45);
                dir = scrWrap(dir, 360);
                var cdir = 0;
                
                if (point_distance(x, y + 24, p.x, p.y) < pDist)
                    cdir = -(90 * sideS);
                
                var xTest = lengthdir_x(mSpeed, dir + cdir);
                var yTest = lengthdir_y(mSpeed, dir + cdir);
                
                if (y > (_yview + 144) && yTest > 0)
                {
                    yTest *= -1;
                    yTest *= -1;
                    sideS *= -1;
                }
                
                if (!instance_place(x + xTest, y + yTest, o31_Pit))
                {
                    image_index++;
                    scrMovX(xTest);
                    scrMovY(yTest);
                }
            }
        }
        else
        {
            t = 0;
            step = 0;
            state = 0;
        }
    }
}
else if (state == 2)
{
    if (t++ >= 15)
    {
        t = 0;
        var p = scr31_pFind(x, y + 24, 0);
        
        if (p != -1)
        {
            with (o31_Mas)
                scrSfx(soundGoonShoot, 50, false, false);
            
            sprite_index = s31_eGoonAtt;
            var shotdir = point_direction(x, y + 16, p.x, p.y - 8);
            shotdir = scrQuantize(shotdir, 15);
            shotdir = scrWrap(shotdir, 360);
            var _cardinal = scr31_WeightedDirection(shotdir);
            dir = _cardinal * 90;
            
            if (_cardinal == 0)
                image_index = 1;
            else if (_cardinal == 1)
                image_index = 2;
            else if (_cardinal == 2)
                image_index = 1;
            else if (_cardinal == 3)
                image_index = 0;
            
            if (_cardinal == 2)
                face = -1;
            else
                face = 1;
            
            var xshot = x + lengthdir_x(12, dir);
            var yshot = y + 16 + lengthdir_y(12, dir);
            var shot = instance_create(xshot, yshot, o31_eBullet1);
            shot.direction = shotdir;
            shot.speed = 1.5;
            shot.sprite_index = s31_eBullet6;
            shot.image_speed = 1/3;
        }
        
        state = 3;
    }
}
else if (state == 3)
{
    t = ++t % 15;
    
    if (t == 0)
        state = 0;
}

if (state == 1 || state == 7)
{
    var _cardinal = scr31_WeightedDirection(dir);
    
    if (_cardinal == 0)
        sprite_index = s31_eGoonSide;
    else if (_cardinal == 1)
        sprite_index = s31_eGoonBack;
    else if (_cardinal == 2)
        sprite_index = s31_eGoonSide;
    else if (_cardinal == 3)
        sprite_index = s31_eGoonFront;
    
    if (_cardinal == 2)
        face = -1;
    else
        face = 1;
}
