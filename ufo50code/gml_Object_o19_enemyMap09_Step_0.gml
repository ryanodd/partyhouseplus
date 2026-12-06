if (!active)
    exit;

if (t++ >= 10)
{
    t = 0;
    image_index++;
    
    if (!place_meeting(x + lengthdir_x(1, dir - 90), y + lengthdir_y(1, dir - 90), oBlockPar))
    {
        dir = scrWrap(dir - 90, 360);
        sRotation = dir;
    }
    else if (place_meeting(x + lengthdir_x(1, dir), y + lengthdir_y(1, dir), oBlockPar))
    {
        dir = scrWrap(dir + 90, 360);
        sRotation = dir;
        x -= lengthdir_x(4, dir);
        y -= lengthdir_y(4, dir);
    }
    
    x += lengthdir_x(4, dir);
    y += lengthdir_y(4, dir);
    
    if (!place_meeting(x + lengthdir_x(1, dir - 90), y + lengthdir_y(1, dir - 90), oBlockPar))
    {
        dir = scrWrap(dir - 90, 360);
        sRotation = dir;
        x += lengthdir_x(4, dir);
        y += lengthdir_y(4, dir);
    }
}
