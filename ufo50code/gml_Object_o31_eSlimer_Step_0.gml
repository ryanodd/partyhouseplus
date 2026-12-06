image_index %= 3;

if (tStun > 0)
{
    tStun--;
    exit;
}

if (state == 0)
{
    step++;
    
    if ((x % 16) == 0 && (y % 16) == 0)
    {
        var xf = lengthdir_x(8, dir);
        var yf = lengthdir_y(8, dir);
        var xs = lengthdir_x(8, dir + 90);
        var ys = lengthdir_y(8, dir + 90);
        var xss = scrQuantize(x - xf - xs - 8, 16);
        var yss = scrQuantize(y - yf - ys - 8, 16);
        
        if (!position_meeting(xss + 8, yss + 8, o31_Slime))
        {
            var slime = instance_create(xss, yss, o31_Slime);
            slime.t = 120;
            slime.image_index = 2;
        }
        
        xss = scrQuantize(((x - xf) + xs) - 8, 16);
        yss = scrQuantize(((y - yf) + ys) - 8, 16);
        
        if (!position_meeting(xss + 8, yss + 8, o31_Slime))
        {
            var slime = instance_create(xss, yss, o31_Slime);
            slime.t = 120;
            slime.image_index = 2;
        }
    }
    
    x += lengthdir_x(1, dir);
    y += lengthdir_y(1, dir);
    
    if (step >= 32)
    {
        step = 0;
        var xf = lengthdir_x(32, dir);
        var yf = lengthdir_y(32, dir);
        
        if (place_meeting(x + xf, y + yf, o31_Pit) || place_meeting(x + xf, y + yf, oBlockPar) || place_meeting(x + xf, y + yf, o31_Dir))
        {
            var xs = lengthdir_x(32, dir + 90);
            var ys = lengthdir_y(32, dir + 90);
            
            if (!(place_meeting(x + xs, y + ys, o31_Pit) || place_meeting(x + xs, y + ys, oBlockPar) || place_meeting(x + xs, y + ys, o31_Dir)) && scrChoose(0, 1) == 0)
                dir = scrWrap(dir + 90, 360);
            else if (!(place_meeting(x - xs, y - ys, o31_Pit) || place_meeting(x - xs, y - ys, oBlockPar) || place_meeting(x - xs, y - ys, o31_Dir)) && scrChoose(0, 1) == 0)
                dir = scrWrap(dir - 90, 360);
            else
                dir = scrWrap(dir + 180, 360);
        }
        else if (scrIRandomRange(0, 2) == 0)
        {
            var xs = lengthdir_x(32, dir + 90);
            var ys = lengthdir_y(32, dir + 90);
            
            if (!(place_meeting(x + xs, y + ys, o31_Pit) || place_meeting(x + xs, y + ys, oBlockPar) || place_meeting(x + xs, y + ys, o31_Dir)) && scrChoose(0, 1) == 0)
            {
                dir = scrWrap(dir + 90, 360);
            }
            else if (!(place_meeting(x - xs, y - ys, o31_Pit) || place_meeting(x - xs, y - ys, oBlockPar) || place_meeting(x - xs, y - ys, o31_Dir)) && scrChoose(0, 1) == 0)
            {
                dir = scrWrap(dir - 90, 360);
            }
            else
            {
                image_speed = 0;
                image_index = floor(image_index);
                state = 1;
            }
        }
    }
}
else if (state == 1)
{
    if (t++ == 20)
    {
        t = 0;
        image_speed = 0.25;
        state = 0;
    }
}
