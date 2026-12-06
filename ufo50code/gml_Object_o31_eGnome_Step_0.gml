var _yview = camera_get_view_y(view_get_camera(0));
depth = -((y + 12) - _yview);

if (tStun > 0)
{
    tStun--;
    exit;
}

if (scr31_OnScreen(16))
    runIn = false;

if (state == 0)
{
    if (instance_exists(oPlayer))
    {
        if (dir == 90 || dir == 270)
        {
            var jtrig = false;
            
            for (var i = 0; i < instance_number(oPlayer); i++)
            {
                if (instance_find(oPlayer, i).x >= (x + 48))
                {
                    with (o31_Mas)
                        scrSfx(soundGnomeAmbush, 55, false, false);
                    
                    jtrig = true;
                    break;
                }
            }
            
            if (jtrig)
            {
                with (o31_eGnome)
                {
                    t = 0;
                    
                    if (dir == 0)
                    {
                        image_index = 5;
                        xl = x + 32 + 8;
                        yl = y;
                    }
                    else if (dir == 90)
                    {
                        image_index = 4;
                        xl = x;
                        yl = y - 32 - 8;
                    }
                    else if (dir == 180)
                    {
                        image_index = 5;
                        xl = x - 32 - 8;
                        yl = y;
                    }
                    else
                    {
                        image_index = 3;
                        xl = x;
                        yl = y + 64 + 8;
                    }
                    
                    yy = y;
                    yOff = 0;
                    ygrav = -2;
                    xsp = (xl - x) / 41;
                    ysp = (yl - y) / 41;
                    state = 10;
                }
            }
        }
    }
    
    if (t++ >= 120)
    {
        t = 0;
        
        if (scr31_OnScreen && instance_exists(oPlayer))
        {
            if (dir == 0)
                image_index = 11;
            else if (dir == 90)
                image_index = 10;
            else if (dir == 180)
                image_index = 11;
            else
                image_index = 9;
            
            var bdir = dir + (scrIRandomRange(-2, 2) * 15);
            var _x = x + lengthdir_x(8, dir);
            var _y = y + lengthdir_y(8, dir);
            var bomb = instance_create(_x, _y, o31_eBomb);
            bomb.dir = bdir;
            bomb.mSpeed = 1;
            bomb.ySpeed = -2;
            
            if (dir == 270)
                bomb.mSpeed += 0.4;
            
            bomb.hitoss = true;
            state = 1;
        }
        else
        {
            t = 110;
        }
    }
}
else if (state == 1)
{
    if (t++ == 30)
    {
        t = scrChoose(0, 30, 90);
        
        if (dir == 0)
            image_index = 8;
        else if (dir == 90)
            image_index = 7;
        else if (dir == 180)
            image_index = 8;
        else
            image_index = 6;
        
        state = 0;
    }
}
else if (state == 10)
{
    x += xsp;
    yy += ysp;
    yOff += ygrav;
    ygrav += 0.1;
    y = yy + yOff;
    
    if (yOff >= 0)
    {
        x = xl;
        y = yl;
        
        if (dir == 0)
            image_index = 2;
        else if (dir == 90)
            image_index = 1;
        else if (dir == 180)
            image_index = 2;
        else
            image_index = 0;
        
        dangerous = true;
        invincible = 0;
        state = 20;
    }
}

if (state == 20)
{
    if (t++ >= 15)
    {
        t = 0;
        var p = scr31_pFind(x, y, 0);
        
        if (p != -1)
        {
            if (scrIRandom(2) == 0 && scr31_OnScreen(16) && instance_number(o31_eBomb) < 2)
            {
                dir = point_direction(x, y, p.x, p.y - 8);
                dir += scrIRandomRange(-60, 60);
                dir = scrQuantize(dir, 20);
                dir = scrWrap(dir, 360);
                var _cardinal = scr31_WeightedDirection(dir);
                
                if (_cardinal == 0)
                    image_index = 11;
                else if (_cardinal == 1)
                    image_index = 10;
                else if (_cardinal == 2)
                    image_index = 11;
                else if (_cardinal == 3)
                    image_index = 9;
                
                if (_cardinal == 2)
                    face = -1;
                else
                    face = 1;
                
                var _x = x + lengthdir_x(8, dir);
                var _y = y + lengthdir_y(8, dir);
                var bomb = instance_create(_x, _y, o31_eBomb);
                bomb.dir = dir;
                bomb.mSpeed = scrRandomRange(0.4, 0.8);
                state = 22;
            }
            else
            {
                var _xview = camera_get_view_x(view_get_camera(0));
                var xCap = clamp(p.x, _xview + 80, _xview + 304);
                var yCap = clamp(p.y - 8, _yview + 32, _yview + 168);
                dir = point_direction(x + 8, y, xCap, yCap);
                dir += (scrIRandomRange(-2, 2) * 15);
                dir = scrQuantize(dir, 15);
                dir = scrWrap(dir, 360);
                var _cardinal = scr31_WeightedDirection(dir);
                
                if (_cardinal == 0)
                    image_index = 5;
                else if (_cardinal == 1)
                    image_index = 4;
                else if (_cardinal == 2)
                    image_index = 5;
                else if (_cardinal == 3)
                    image_index = 3;
                
                if (_cardinal == 2)
                    face = -1;
                else
                    face = 1;
                
                var _spd = scrChoose(0.8, 1.2);
                mSpeed = _spd;
                ysp = -_spd;
                state = 21;
            }
        }
    }
}
else if (state == 21)
{
    var xTest = lengthdir_x(mSpeed, dir);
    var yTest = lengthdir_y(mSpeed, dir);
    
    if (!instance_place(x + xTest, y - yOff, oBlockPar))
        x += xTest;
    
    if (!instance_place(x, (y - yOff) + yTest, oBlockPar))
        yy += yTest;
    
    yOff += ysp;
    ysp += 0.1;
    y = yy + yOff;
    
    if (yOff >= 0)
    {
        yOff = 0;
        ysp = 0;
        var _cardinal = scr31_WeightedDirection(dir);
        
        if (_cardinal == 0)
            image_index = 2;
        else if (_cardinal == 1)
            image_index = 1;
        else if (_cardinal == 2)
            image_index = 2;
        else if (_cardinal == 3)
            image_index = 0;
        
        if (_cardinal == 2)
            face = -1;
        else
            face = 1;
        
        if (position_meeting(x, y + 16, o31_Pit))
        {
            instance_destroy();
            exit;
        }
        
        t = scrChoose(0, 5, 10);
        state = 20;
    }
}
else if (state == 22)
{
    if (t++ == 30)
    {
        t = 0;
        var _cardinal = scr31_WeightedDirection(dir);
        
        if (_cardinal == 0)
            image_index = 2;
        else if (_cardinal == 1)
            image_index = 1;
        else if (_cardinal == 2)
            image_index = 2;
        else if (_cardinal == 3)
            image_index = 0;
        
        if (_cardinal == 2)
            face = -1;
        else
            face = 1;
        
        state = 20;
    }
}
