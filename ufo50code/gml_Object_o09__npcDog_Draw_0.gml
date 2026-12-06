img = animStart + animFrame;

if (!blinkToggle)
{
    if (faceLeft)
        draw_sprite_ext(sprite_index, img, round(x), round(y - z), -image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    else
        draw_sprite_ext(sprite_index, img, round(x), round(y - z), image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

if (o09__Game.debugOn)
    draw_text(x, y, string(state) + ":" + string(target) + ":" + string(goodBoy) + ":" + string(dist) + ":" + string(moveCount));
