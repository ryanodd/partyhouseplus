var xOff = 0;

if (tHit > 0)
    xOff = scrChoose(-1, 1);

if (state == 1)
    draw_sprite(s37_UFOShadow, 0, origX, origY);

draw_sprite(sprite_index, img, x + xOff, y);
