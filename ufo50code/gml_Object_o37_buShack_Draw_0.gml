var xOff = 0;

if (tHit > 0)
    xOff = scrChoose(-1, 1);

draw_sprite(sprite_index, level + meat, x + xOff, y);
