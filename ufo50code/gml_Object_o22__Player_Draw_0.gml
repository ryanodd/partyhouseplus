var _x = x + round(clamp(resistShake, -2, 2));
draw_sprite(s22_ShadowWide, 0, x, y + 13);

if (!blinkToggle)
    draw_sprite_ext(sprite_index, image_index, _x, y - z, faceDir, 1, 0, c_white, 1);
else
    scrSpriteColored(sprite_index, image_index, _x, y - z, faceDir, 1, 16777215);
