if (phase == 0)
{
    if (verify(o03_Ufo))
    {
        if (point_distance(xx, yy, o03_Ufo.x, o03_Ufo.y) < range)
            phase = 1;
    }
}
else if (phase == 1)
{
    var _reset = false;
    
    if (!verify(o03_Ufo))
    {
        _reset = true;
    }
    else
    {
        if (place_meeting(x, y, oPlayer))
        {
            with (o03_Mas)
                scrSfx(soundCirclerPoof, 50);
            
            var _fx = scrFX(s03_Explode2, 0.25, x, y);
            _fx.flickerMode = true;
            _fx.depth = -50;
            instance_destroy();
            exit;
        }
        
        var _udir = round(point_direction(xx, yy, o03_Ufo.x, o03_Ufo.y));
        
        if (_udir > (360 - sprd) || _udir < sprd)
        {
            if (!trig[0])
            {
                with (o03_Mas)
                    scrSfx(soundCirclerTick, 40);
                
                trig[0] = true;
            }
        }
        
        for (var i = 1; i <= 3; i++)
        {
            var _dir = 90 * i;
            
            if (_udir > (_dir - sprd) && _udir < (_dir + sprd))
            {
                if (!trig[i])
                {
                    with (o03_Mas)
                        scrSfx(soundCirclerTick, 30);
                    
                    trig[i] = true;
                }
            }
        }
        
        if (point_distance(xx, yy, o03_Ufo.x, o03_Ufo.y) > range)
        {
            if (tt++ >= 45)
                _reset = true;
        }
        else
        {
            tt = 0;
        }
    }
    
    if (trig[0] && trig[1] && trig[2] && trig[3])
    {
        tt = 0;
        phase = 2;
    }
    else if (_reset)
    {
        trig[0] = false;
        trig[1] = false;
        trig[2] = false;
        trig[3] = false;
        tt = 0;
        phase = 0;
    }
}
else if (phase == 2)
{
    if (tt++ >= 30)
    {
        with (o03_Mas)
            scrSfx(soundDestroy, 50);
        
        if (verify(oPlayer))
        {
            var oDir = point_direction(oPlayer.x, oPlayer.y, x + 8, y + 8);
            var orb = instance_create(x + 8, y + 8, o03_FuelOrb);
            orb.direction = oDir;
            orb.speed = 6;
            orb.state = 1;
            orb.pointsWorth = 500;
            orb.image_index = 0;
            orb.image_speed = 1;
        }
        
        scrFX(s03_Explode1, 0.5, x, y);
        instance_destroy();
    }
}
