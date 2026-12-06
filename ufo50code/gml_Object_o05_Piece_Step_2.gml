depth = room_height - y;

if (tPlaceFx > 0)
    tPlaceFx--;

if (tSpawnFx > 0)
    tSpawnFx--;

timer++;

if (type < 0)
{
    if (type == PIECE_DEMON_MAJOR)
    {
        if (hp == 2)
            sprite_index = s05_DemonMajor;
        else
            sprite_index = s05_DemonMajorHurt;
    }
    
    if (type == PIECE_DEMON_ELDER)
    {
        if (hp == 2)
            sprite_index = s05_DemonElder;
        else
            sprite_index = s05_DemonElderHurt;
    }
}

if (damageTimer)
{
    image_index = 5;
    damageTimer--;
    isFlickering = true;
    
    if (damageTimer == 0)
    {
        isFlickering = false;
        image_index = 4;
    }
}

if (hp == 0)
{
}
