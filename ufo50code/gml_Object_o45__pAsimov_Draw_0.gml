if (crouching && sprite_index == s45_pAsimovCrouching)
    image_index = 1;

if (blinkToggle)
{
    if (sprite_index == s45_pAsimovHit)
    {
        if (on_ground)
            draw_sprite_ext(sprite_index, 2, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
        else if (vspd < 0)
            draw_sprite_ext(sprite_index, 0, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
        else
            draw_sprite_ext(sprite_index, 1, x, y, xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
    else
    {
        var _col = 16777215;
        
        if (chargeCount == chargeCountMax)
        {
            if (((current_time div 100) % 2) == 0)
            {
                scrSpriteColored(sprite_index, image_index, x, y, xscale, image_yscale, global.palette[18]);
                _col = global.palette[2];
                gpu_set_blendmode(bm_add);
            }
        }
        
        draw_sprite_ext(sprite_index, image_index, x, y, xscale, image_yscale, image_angle, _col, image_alpha);
        gpu_set_blendmode(bm_normal);
    }
}

if (carry)
    draw_sprite(s45_fBarrelThrow, 0, x, y - 24);
