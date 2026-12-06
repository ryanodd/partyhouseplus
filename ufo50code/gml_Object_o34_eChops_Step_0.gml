event_inherited();

if (tRoll > -1)
{
    t++;
    
    if (tRoll++ == 32)
    {
        sprite_index = mySprite[0];
        image_index = 0;
        tRoll = -1;
    }
}

if (t < mSpeed)
{
    t++;
}
else
{
    t = 0;
    image_index++;
    
    if (((x - 8) % 16) == 0)
    {
        if (scrIRandomRange(0, rollRand) == 0)
        {
            tRoll = 0;
            sprite_index = mySprite[1];
            image_index = 0;
            rollRand = 30 / loopP;
        }
        else
        {
            rollRand--;
        }
    }
    
    if (instance_position(x + (9 * face), y + 16, oCliff))
        x += (4 * face);
    else
        face = -face;
}
