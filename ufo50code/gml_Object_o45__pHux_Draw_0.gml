if (blinkCount > 0)
{
    blinkCount -= 1;
    
    if (blinkCount == 0)
    {
        invincible = false;
        blinkToggle = false;
    }
    else if (blinkToggleCount < 4)
    {
        blinkToggleCount += 1;
    }
    else
    {
        blinkToggleCount = 0;
        blinkToggle = !blinkToggle;
    }
}

if (!blinkToggle)
{
    if (room != rm45_CyberOwls2)
        draw_sprite_ext(s45_pHuxShadow, 0, x, y, 1, 1, 0, c_black, 1);
    
    draw_sprite_ext(sprite_index, imageID + imageToggle, x, y - z, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
