if (place_meeting(x + mdir, y, oBlockPar))
    mdir *= -1;

xx += (mdir * xsp);
x = floor(xx);
ysp += 0.1;

if (place_meeting(x, yy + ysp, oBlockPar))
{
    if (ysp > 0)
    {
        var _safety = 0;
        
        while (!place_meeting(x, y + 1, oBlockPar))
        {
            y++;
            
            if (_safety++ >= 10)
                break;
        }
        
        yy = y;
        xsp = scrChoose(1/3, 2/3, 1);
        ysp = scrChoose(-2, -3, -4);
        
        if (ysp == -4)
        {
            with (o38_Mas)
                scrSfx(soundCursedBounce, 50, false, false);
        }
        
        if (scrIRandom(5) == 0)
        {
            if (stateshot == 0)
                stateshot = 1;
        }
    }
    else
    {
        ysp = 0;
    }
}

yy += ysp;
y = floor(yy);

if (stateshot == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (verify(oPlayer))
        {
            with (o38_Mas)
                scrSfx(soundCursedShoot, 50, false, false);
            
            var b = instance_create(x, y + 8, o38_Bullet10);
            b.speed = 2;
            b.direction = round(point_direction(x, y, oPlayer.x, oPlayer.y + 8) / 15) * 15;
            b.depth = depth - 1;
        }
        
        stateshot = 2;
    }
}
else if (stateshot == 2)
{
    if (t++ >= 120)
    {
        t = 0;
        stateshot = 0;
    }
}

if (tImg++ >= 20)
{
    tImg = 0;
    image_index = (image_index + 1) % 2;
    
    if (face == -1)
        image_index += 2;
}
