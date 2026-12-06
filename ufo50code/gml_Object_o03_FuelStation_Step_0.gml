if (screenTrig == 0)
    exit;

if (state == 0)
{
    if (t++ >= 360)
    {
        t = 0;
        
        for (var i = 0; i < 3; i++)
        {
            orb[i] = instance_create(x + 8, y - 2, o03_FuelOrb);
            orb[i].direction = 65 + (25 * i);
            orb[i].speed = 1;
            orb[i].state = 0;
            orb[i].pointsWorth = 0;
            orb[i].image_index = 0;
            orb[i].image_speed = 0;
            
            if (room == rm03_UFO_w6)
                orb[i].image_index = 2;
        }
        
        state = 1;
    }
}
else if (state == 1)
{
    if (verify(oPlayer))
    {
        if (point_distance(x + 8, y - 16, oPlayer.x, oPlayer.y) < 40)
        {
            for (var i = 0; i < 3; i++)
            {
                with (orb[i])
                    state = 1;
            }
            
            state = 0;
        }
    }
}
