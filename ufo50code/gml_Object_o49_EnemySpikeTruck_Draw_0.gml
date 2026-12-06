if (rageCounter >= RAGE_WARNING && rageCounter <= RAGE_ONSET)
{
    if (round(rageCounter / 5) == (rageCounter / 5))
        turnWhite = !turnWhite;
    
    if (turnWhite)
    {
        gpu_set_fog(true, c_white, 0, 0);
        draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, c_white, 1);
        gpu_set_fog(false, c_white, 0, 0);
    }
    else
    {
        draw_self();
    }
}
else
{
    draw_self();
}
