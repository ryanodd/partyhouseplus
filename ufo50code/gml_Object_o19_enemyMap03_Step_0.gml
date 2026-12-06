if (!active)
    exit;

if (t++ >= 30)
    t = 0;

var track = false;

if (instance_exists(o19_Lizard))
{
    if (!o19_Lizard.misty && point_distance(x, y, o19_Lizard.x, o19_Lizard.y) < 144)
    {
        track = true;
        var dir = point_direction(x, y, o19_Lizard.x, o19_Lizard.y);
        var xn = xx + lengthdir_x(0.25, dir);
        var yn = yy + lengthdir_y(0.25, dir);
        
        if (!place_meeting(xn, y, oBlockPar) && abs(xBase - xn) < 48)
        {
            xx = xn;
            x = round(xx);
        }
        
        if (!place_meeting(x, yn, oBlockPar) && abs(yBase - yn) < 48)
        {
            yy = yn;
            y = round(yy);
        }
    }
}

if (!track)
{
    if (abs(xBase - xx) > 0.5)
    {
        xx += ((xBase - xx) * 0.01);
        x = round(xx);
    }
    
    if (abs(yBase - yy) > 0.5)
    {
        yy += ((yBase - yy) * 0.01);
        y = round(yy);
    }
}

dist = point_distance(xBase, yBase, x, y);
