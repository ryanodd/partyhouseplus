if (levelBGM[currLevel] != -4)
    scrBGM(levelBGM[currLevel]);

dispWave = false;

if (wave != 1)
{
    with (o44__Fire)
    {
        for (var i = 0; i < 4; i++)
        {
            var xt = x + 8 + lengthdir_x(16, 90 * i);
            var yt = y + 8 + lengthdir_y(16, 90 * i);
            var obj = instance_position(xt, yt, o44__Food);
            
            with (obj)
            {
                if (cooked == 0)
                {
                    cooked = 1;
                }
                else if (cooked == 1)
                {
                    cooked = 2;
                    cookFx = true;
                }
            }
        }
    }
    
    with (o44__Food)
    {
        cooked = min(cooked, 2);
        bonusDraw = false;
    }
}

with (o44_Cave)
    bonusDraw = false;

with (o44_Player)
    canInteract = true;
