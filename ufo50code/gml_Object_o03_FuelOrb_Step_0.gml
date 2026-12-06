if (room != rm03_UFO_w6 && image_speed > 0)
{
    if (image_index >= 1 && image_index < 2)
        image_index++;
}

if (state == 0)
{
    if (speed > 0)
        speed = max(speed - 0.04, 0);
    
    sine = scrWrap(sine + 3, 360);
    y += (dsin(sine) * 0.2);
}
else if (state == 1)
{
    if (!verify(oPlayer))
    {
        instance_destroy();
        exit;
    }
    
    if (speed > 3)
        speed -= 0.1;
    else if (speed < 3)
        speed += 0.1;
    
    if (turn < 1)
        turn += 0.02;
    
    var pDir = point_direction(x, y, oPlayer.x, oPlayer.y);
    direction -= (scrAngleDiff(direction, pDir) * turn);
    var ufo = instance_place(x, y, oPlayer);
    
    if (verify(ufo))
    {
        if (pointsWorth == 0)
        {
            with (o03_Mas)
                scrSfx(soundGetFuel[scrChoose(0, 1, 2)], 20);
        }
        else
        {
            scr03_Score(pointsWorth);
        }
        
        with (o03_Mas)
        {
            hudFuelGlow = 0;
            gfuel = floor(ufo.fuel / 10) + 1;
        }
        
        with (ufo)
        {
            fuel += 30;
            fuel = ceil(fuel / 10) * 10;
            fuel = min(fuel, 100);
            flash = 1;
        }
        
        instance_destroy();
    }
}
