event_inherited();
var _ground = 158;

if (!hitstun || ysp <= 0)
{
    ysp += ugrav;
    ysp = clamp(ysp, -yspmax, yspmax);
    
    if ((yy + ysp) > _ground)
    {
        if (landframe == 0 && steps == 0)
        {
            with (o47_Control)
            {
                scrSfx(soundEnemyBounceHard, 80);
                screenshake = 10;
            }
        }
        
        yy = _ground;
        image_index = 0;
        jumpstepnum = 10;
        
        if (steps == 2)
            jumpstepnum = 16;
        
        landframe++;
        
        if (landframe >= jumpstepnum)
        {
            landframe = 0;
            steps = (steps + 1) % 3;
            
            if (steps == 1)
            {
                ysp = -2;
                xsp = spawnSide * -1.25;
                ugrav = 0.1;
                xspfric = 0.05;
            }
            else if (steps == 2)
            {
                ysp = -4;
                xsp = spawnSide * -1.5;
                ugrav = 0.2;
                xspfric = 0.05;
            }
            else
            {
                ysp = -3.25;
                xsp = spawnSide * -1.8;
                ugrav = 0.075;
                xspfric = 0.022;
            }
        }
    }
    else
    {
        xsp -= (-xspfric * spawnSide);
        image_index = steps;
    }
}
