if (rise > 0)
{
    for (var i = 0; i < 4; i++)
    {
        if (dflash == 0)
            draw_sprite(s24_ePlantStem, 0, xNode[i], yNode[i]);
        else
            scrSpriteColored(s24_ePlantStem, 0, xNode[i], yNode[i], 1, 1, 16777215);
    }
}

event_inherited();
