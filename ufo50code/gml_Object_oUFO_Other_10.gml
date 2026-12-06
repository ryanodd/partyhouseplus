if (position_meeting(x, y, o03_Water))
{
    if (!inWater)
    {
        with (o03_Mas)
            scrSfx(soundWaterEnter, 50);
        
        inWater = true;
        sprite_index = sUFOWet;
    }
}
else if (inWater)
{
    with (o03_Mas)
        scrSfx(soundWaterExit, 48);
    
    inWater = false;
    sprite_index = sUFO;
}
