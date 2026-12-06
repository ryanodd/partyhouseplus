if (!active)
    exit;

if (passiveMode)
    exit;

if (t++ >= 1)
{
    t = 0;
    x += lengthdir_x(1, dir);
    y += lengthdir_y(1, dir);
    var x1 = x + lengthdir_x(1, dir);
    var y1 = y + lengthdir_y(1, dir);
    var x2 = x + lengthdir_x(1, dir - (90 * face));
    var y2 = y + lengthdir_y(1, dir - (90 * face));
    
    if (!place_meeting(x2, y2, oBlockPar))
        dir -= (90 * face);
    else if (place_meeting(x1, y1, oBlockPar))
        dir += (90 * face);
    
    dir = scrWrap(dir, 360);
}
