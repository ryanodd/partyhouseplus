if (state == 0)
{
    if (speed > 0)
    {
        speed -= 0.25;
    }
    else
    {
        state = 1;
        speed = 2;
        
        if (instance_exists(oPlayer))
            direction = point_direction(x, y, oPlayer.x, oPlayer.y);
    }
}
