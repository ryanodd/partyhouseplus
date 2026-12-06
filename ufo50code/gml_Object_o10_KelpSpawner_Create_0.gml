for (var i = -1; i < image_xscale; i += 1)
{
    with (instance_create(x + lengthdir_x(16 * i, other.image_angle), y + lengthdir_y(16 * i, other.image_angle), o10_KelpGrowth))
    {
        image_angle = other.image_angle;
        spawnedBy = other.id;
        currNum = i;
        maxNum = i;
        visible = i >= 0;
    }
    
    with (o10_KelpGrowth)
    {
        if (spawnedBy == other.id)
        {
            maxNum = i;
            
            if (currNum != maxNum)
                image_index = 1;
        }
    }
}

instance_destroy();
