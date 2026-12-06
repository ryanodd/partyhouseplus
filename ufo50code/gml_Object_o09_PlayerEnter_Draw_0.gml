draw_sprite(s09_Shadow, 0, x, y);

if (hspeed < 0)
    draw_sprite_ext(sprite_index, image_index, x, y, -1, 1, image_angle, image_blend, image_alpha);
else
    draw_self();

if (itemType > -1)
{
    ty = 0;
    
    if (itemType == 1)
    {
        spr = s09_iMolotovHold;
    }
    else if (itemType == 2)
    {
        spr = s09_iLeg;
    }
    else if (itemType == 3)
    {
        spr = s09_iHeadHold;
        ty = 8;
    }
    else if (itemType == 4)
    {
        spr = s09_iKnifeHold;
    }
    else if (itemType == 5)
    {
        spr = s09_iPlank;
    }
    else if (itemType == 6)
    {
        spr = s09_iChain;
    }
    else if (itemType == 7)
    {
        spr = s09_iChainsaw;
    }
    else if (itemType == 8)
    {
        spr = s09_iShotgun;
    }
    else
    {
        spr = s09_iPipe;
    }
    
    if (itemType == 8 && speed == 0)
    {
    }
    else
    {
        draw_sprite_ext(spr, 1, x - 6, (y - 34) + ty, 1, 1, image_angle, image_blend, image_alpha);
    }
}
