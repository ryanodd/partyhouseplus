event_inherited();

if (!hasCarrot)
{
    if (carrotCount < carrotCountMax)
    {
        carrotCount += 1;
    }
    else
    {
        hasCarrot = true;
        carrotCount = 0;
    }
}

if (hasCarrot)
    sprite_index = sPet_ItemDirtOn;
else
    sprite_index = sPet_ItemDirt;
