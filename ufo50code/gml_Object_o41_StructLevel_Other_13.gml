for (var i = 0; i < instance_number(o41_BlockMicro); i++)
{
    var tmpBlock = instance_find(o41_BlockMicro, i);
    
    with (tmpBlock)
    {
        image_index = other.microColors[scrIRandom(other.microColorTotal - 1)];
        image = image_index;
    }
}

for (var i = 0; i < instance_number(o41_BlockBig); i++)
{
    var tmpBlock = instance_find(o41_BlockBig, i);
    
    with (tmpBlock)
    {
        if (o41_Game.microInterior)
            sprite_index = s41_BlockBigDarker;
        
        image_index = other.microColors[scrIRandom(other.microColorTotal - 1)];
        childBlock = image_index;
    }
}

for (var i = 0; i < instance_number(o41_BlockBigInvincible); i++)
{
    var tmpBlock = instance_find(o41_BlockBigInvincible, i);
    
    with (tmpBlock)
    {
        if (x >= (room_width - 32))
        {
            if (o41_Game.microInterior)
            {
                image_index = other.microColors[scrIRandom(other.microColorTotal - 1)];
                sprite_index = s41_MicroInvincibleBlock;
            }
            else
            {
                image_index = other.microMapRightColor;
            }
        }
        else if (x <= 32)
        {
            if (o41_Game.microInterior)
            {
                image_index = other.microColors[scrIRandom(other.microColorTotal - 1)];
                sprite_index = s41_MicroInvincibleBlock;
            }
            else
            {
                image_index = other.microMapLeftColor;
                
                if (image_xscale != -1)
                {
                    image_xscale = -1;
                    x += 32;
                }
            }
        }
        else
        {
            image_index = other.microColors[scrIRandom(other.microColorTotal - 1)];
        }
    }
}

for (var i = 0; i < (room_height - 96); i += 16)
{
    var bail = 0;
    var platColor;
    
    do
    {
        platColor = microColors[scrIRandom(microColorTotal - 1)];
        bail++;
    }
    until (platColor != 24 || bail == 20);
    
    for (var j = 0; j < instance_number(o41_PlatformMicro); j++)
    {
        var tmpPlat = instance_find(o41_PlatformMicro, j);
        
        if (verify(tmpPlat))
        {
            if (o41_Game.microInterior)
                tmpPlat.sprite_index = s41_PlatMicroDarker;
            
            if (tmpPlat.y == i)
                tmpPlat.image_index = platColor;
        }
    }
}
