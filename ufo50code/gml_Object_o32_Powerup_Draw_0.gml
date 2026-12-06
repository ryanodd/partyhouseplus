if (!collected)
    exit;

var _y = floor((y - zHeight) + ySin);

if (global.halfTime)
    draw_sprite_part(sprite_index, powerupType, 0, 0, 8, 16, round(x - xOffFx), round(_y + yOffFx));
else
    draw_sprite_part(sprite_index, powerupType, 8, 0, 8, 16, round(x + 8 + xOffFx), round(_y + yOffFx));
