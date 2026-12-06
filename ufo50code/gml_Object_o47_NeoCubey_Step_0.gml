event_inherited();

if (!active)
{
    if (!fromAbove)
    {
        if (spawnSide == 1)
            targetx = 304 + ((y / 160) * 64);
        else
            targetx = 80 - ((y / 160) * 64);
        
        targety = ystart;
    }
    else
    {
        targetx = xstart;
        targety = 32;
    }
    
    xx += ((targetx - xx) / 15);
    yy += ((targety - yy) / 15);
    
    if (point_distance(xx, yy, targetx, targety) < 2)
    {
        active = 1;
        
        if (verify(oPlayer))
        {
            var dir2p = point_direction(x, y, oPlayer.x, oPlayer.y);
            xsp = lengthdir_x(2, dir2p);
            ysp = lengthdir_y(2, dir2p);
        }
        
        image_speed = 0.2;
    }
}

if (yy > 168)
    event_user(0);
