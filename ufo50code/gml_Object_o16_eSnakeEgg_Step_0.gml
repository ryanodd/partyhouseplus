if (state == 0)
{
    if (t++ == 40)
    {
        t = 90;
        x = xx;
        image_index = 2;
        var dir;
        
        if (instance_exists(oPlayer))
        {
            dir = round(point_direction(x + 8, y + 8, oPlayer.x, oPlayer.y) / 30) * 30;
            dir += scrChoose(-30, 30);
            
            while ((dir % 90) == 0)
                dir += scrChoose(-30, 30);
        }
        else
        {
            dir = scrChoose(0, 90, 180, 270) + scrChoose(30, 60);
        }
        
        xsp = lengthdir_x(1/3, dir);
        ysp = lengthdir_y(1/3, dir);
        state = 10;
    }
}

if (state == 10)
{
    if (ta++ == 5)
    {
        ta = 0;
        
        if (image_index == 2)
            image_index = 3;
        else
            image_index = 2;
    }
    
    xx += xsp;
    yy += ysp;
    x = round(xx);
    y = round(yy);
    var wall1 = instance_place(xx + xsp, yy, oBlockPar);
    var wall2 = instance_place(xx, yy + ysp, oBlockPar);
    
    if (wall1)
        xsp *= -1;
    
    if (wall2)
        ysp *= -1;
    
    if (fstate == 0)
    {
        if (t++ == 240)
        {
            t = 0;
            rdir = scrChoose(-1, 1);
            fstate++;
        }
    }
    else if (fstate == 1)
    {
        rot -= (2 * rdir);
        
        if (rot < 0)
            rot += 360;
        else if (rot >= 360)
            rot -= 360;
        
        if (t++ == 6)
        {
            t = 0;
            var f = instance_create(x + 8 + lengthdir_x(8, rot), y + 8 + lengthdir_y(8, rot), o16_Fire);
            f.speed = 6;
            f.direction = rot;
            
            if (step++ == 48)
            {
                step = 0;
                fstate = 0;
            }
        }
    }
}
