if (!instance_exists(dad))
    instance_destroy();

if (photoed)
{
    if (dad.object_index == o46_eConductor)
    {
        photoed = false;
        dad.photoed = true;
        dad.unveil = 1;
        dad.tUnveil = 0;
        dad.image_index = 0;
    }
    else
    {
        with (dad)
        {
            t = 0;
            tPhoto = 0;
            photoed = true;
            image_speed = 0;
            image_index = 0;
            y = yy;
            fake = -1;
            state = 0;
        }
        
        instance_destroy();
    }
}
