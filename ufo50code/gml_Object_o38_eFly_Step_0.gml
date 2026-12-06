if (!active)
    exit;

if (!scrOnScreenEx(32))
    exit;

sine += scrIRandomRange(4, 8);

if (sine > 360)
    sine -= 360;

ySpeed = sin(degtorad(sine)) * 0.5;
scrMovY(ySpeed);

if (instance_exists(oPlayer))
{
    if (track == false)
    {
        if (point_distance(x + 8, y + 8, oPlayer.x, oPlayer.y) < 128)
        {
            track = true;
            dir = point_direction(x + 8, y + 8, oPlayer.x, oPlayer.y) + scrIRandomRange(-30, 30);
            dir = round(dir / 15) * 15;
        }
    }
    else if (point_distance(x + 8, y + 8, oPlayer.x, oPlayer.y) > 160)
    {
        track = false;
    }
}
else
{
    track = false;
}

if (t++ == 40)
{
    t = 0;
    
    if (track == true)
    {
        dir = point_direction(x + 8, y + 8, oPlayer.x, oPlayer.y) + scrIRandomRange(-30, 30);
        dir = round(dir / 15) * 15;
    }
    else
    {
        dir = scrIRandomRange(0, 23) * 15;
    }
}

var movX = lengthdir_x(mSpeed, dir);
var movY = lengthdir_y(mSpeed, dir);
scrMovX(movX);
scrMovY(movY);
