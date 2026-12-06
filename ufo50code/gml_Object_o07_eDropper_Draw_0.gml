if (scr07_CheckDrawOkay())
    exit;

var img = myType * 2;

if (moveCount > (moveCountMax - 60) || moveCount < 30)
    img++;

if (blink > 0 && blinkToggle)
    exit;

draw_sprite_ext(sprite_index, img, x, y, image_xscale, image_yscale, 0, image_blend, image_alpha);
