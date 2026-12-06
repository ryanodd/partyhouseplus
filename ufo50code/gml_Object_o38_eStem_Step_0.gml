event_inherited();

if (!active)
    exit;

if (num == 0)
{
    if (!trig)
    {
        if (verify(oPlayer))
        {
            if (point_distance(x, y, oPlayer.x, oPlayer.y) < 80)
            {
                if ((dir == 1 && oPlayer.x > x) || (dir == -1 && oPlayer.x < x))
                    trig = true;
            }
        }
    }
    else if (t++ == 20)
    {
        t = 0;
        num++;
    }
}
else if (state == 0)
{
    if (t++ == 3)
    {
        t = 0;
        state++;
        image_speed = 1/3;
        
        if (num < 6 && verify(oPlayer))
        {
            with (o38_Mas)
                scrSfx(soundStemGrow, 50);
            
            var _dir = round(point_direction(x, y, oPlayer.x, oPlayer.y) / 15) * 15;
            _dir += scrChoose(-30, -15, 15, 30);
            var s = instance_create(x + lengthdir_x(8, _dir), y + lengthdir_y(8, _dir), o38_eStem);
            s.num = num + 1;
            s.image_index = image_index - 1;
            s.image_speed = 1/3;
        }
    }
}
else if (state == 1)
{
    if (t++ == 90)
    {
        image_index = 0;
        image_speed = 0;
        state = 2;
    }
}
else if (state == 2)
{
    if (ysp < 3)
        ysp += 0.02;
    
    y += ysp;
    
    if (place_meeting(x, y, oBlockPar))
    {
        var fx = scrFX(s38_WhiteBall, 0.5, x, y);
        fx.depth = -10;
        instance_destroy();
    }
}
