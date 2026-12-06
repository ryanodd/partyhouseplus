if (!blinkToggle)
{
    if (type == 2)
    {
        for (var i = p3bombs; i > 0; i--)
        {
            var ysin = round(dsin(bsin + (i * 60)) * 1.5);
            var j = i * 3;
            draw_sprite(s17_p3bomb, 0, xTrail[j], yTrail[j] + ysin + 6 + (10 * i));
        }
    }
    
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    
    if (type == 0)
    {
        if (passiveCharge > 20 && (passiveCharge % 4) < 3)
        {
            if (passiveCharge <= 64)
                draw_sprite(s17_p2charge, 0, x, y - 16);
            else if (passiveCharge <= 108)
                draw_sprite(s17_p2charge, 1, x, y - 16);
            else if (passiveCharge <= 152)
                draw_sprite(s17_p2charge, 2, x, y - 16);
            else if (passiveCharge <= 196)
                draw_sprite(s17_p2charge, 3, x, y - 16);
            else if (passiveCharge < 240)
                draw_sprite(s17_p2charge, 4, x, y - 16);
            else if (passiveCharge == 240)
                draw_sprite(s17_p2charge, 5, x, y - 16);
        }
    }
}
