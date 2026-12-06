if (!scrTransitionDone())
    exit;

if (o10_Game.spawnBosses)
    exit;

var _y = y + shake;

if (blink == 0 || (blink % 4) > 2)
    draw_sprite(sprite_index, image_index, x, _y);
