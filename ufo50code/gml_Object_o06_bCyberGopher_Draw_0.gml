if ((flashing % 10) >= 5 && hp > 0)
    exit;

draw_sprite(sprite_index, image_index, x + scrIRandomRange(-shaking, shaking), y);

if (state == 2 && myTurn == 2 && !(targetX == x && targetY == y))
    draw_sprite(s06_CyberGopherTarget, shots_fired > 0, targetX, targetY);
