if (blink > 0)
{
    if (blinkToggle)
    {
        if (faceLeft)
            scrSpriteColored(s25_Ant, (type * 40) + (class * 10) + (hurt * 20) + (dir * 2) + walkAnimToggle, x, y, -image_xscale, image_yscale, 16777215);
        else
            scrSpriteColored(s25_Ant, (type * 40) + (class * 10) + (hurt * 20) + (dir * 2) + walkAnimToggle, x, y, image_xscale, image_yscale, 16777215);
    }
    else if (faceLeft)
    {
        draw_sprite_ext(s25_Ant, (type * 40) + (class * 10) + (hurt * 20) + (dir * 2) + walkAnimToggle, x, y, -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
    else
    {
        draw_sprite_ext(s25_Ant, (type * 40) + (class * 10) + (hurt * 20) + (dir * 2) + walkAnimToggle, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
}
else if (faceLeft)
{
    draw_sprite_ext(s25_Ant, (type * 40) + (class * 10) + (hurt * 20) + (dir * 2) + walkAnimToggle, x, y, -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
else
{
    draw_sprite_ext(s25_Ant, (type * 40) + (class * 10) + (hurt * 20) + (dir * 2) + walkAnimToggle, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

if (carryFood)
    draw_sprite(s25_Food, 0, x, y - 8);
