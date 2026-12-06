if (place_meeting(x, y, oBlockPar))
{
    instance_destroy();
    exit;
}

if (speed > 2)
    speed = max(speed * 0.9, 2);

var ufo = instance_place(x, y, oUFO);

if (verify(ufo))
{
    if (ufo != dad)
    {
        with (ufo)
        {
            xSpeed *= 0.7;
            ySpeed *= 0.7;
            
            if (life > 1)
            {
                var _fx = scrFX(s28_Hit2, 0.25, x, y);
                
                with (_fx)
                    depth = -200;
            }
            
            scr28_Damage();
        }
        
        instance_destroy();
    }
}
