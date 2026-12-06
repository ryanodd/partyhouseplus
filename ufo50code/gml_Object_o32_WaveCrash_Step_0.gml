t++;

if (t > 8 && (t % 4) == 0)
{
    var _col = instance_place(x, y, o32_dWaterWay);
    
    if (place_meeting(x, y, oBlockPar) || (_col != spawnedFromWater && _col != -4))
    {
        img++;
        image_index = img;
        
        if (img >= 7)
            instance_destroy();
    }
    else
    {
        y += lengthdir_y(16, direction);
        x += lengthdir_x(16, direction);
        wavetrail++;
    }
}

if (t >= 120)
    instance_destroy();
