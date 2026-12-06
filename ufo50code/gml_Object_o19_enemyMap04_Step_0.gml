if (!active)
    exit;

if (state == 0)
{
    spd *= 0.95;
    
    if (spd < 0.15)
        state++;
}
else if (state == 1)
{
    if (track > 0.1)
        track *= 0.98;
    else
        track = 0.1;
    
    if (instance_exists(o19_Lizard))
    {
        if (!o19_Lizard.misty)
        {
            var dirAim = round(point_direction(x, y, oPlayer.x, oPlayer.y) / 15) * 15;
            dir -= clamp(scrAngleDiff(dir, dirAim) * track, -1, 1);
        }
        else
        {
            dir -= clamp(rDir * track, -1, 1);
        }
        
        dir = round(dir);
    }
    
    if (spd < 1)
        spd += 0.005;
    else
        spd = 1;
}

var xsp = lengthdir_x(spd, dir);
var ysp = lengthdir_y(spd, dir);

if (place_meeting(x + sign(xsp), y, oBlockPar))
{
    xsp *= -1;
    dir = round(point_direction(x, y, x + xsp, y + ysp));
    rDir = scrIRandomRange(15, 45) * scrChoose(-1, 1);
}

if (place_meeting(x, y + sign(ysp), oBlockPar))
{
    ysp *= -1;
    dir = round(point_direction(x, y, x + xsp, y + ysp));
    rDir = scrIRandomRange(15, 45) * scrChoose(-1, 1);
}

scrMovX(xsp);
scrMovY(ysp);

if (t++ >= 600)
    instance_destroy();
