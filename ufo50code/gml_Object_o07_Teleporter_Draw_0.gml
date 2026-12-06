if ((verify(o07__Game) && o07__Game.introPlaying != 0) || instance_exists(o07_ScreenFade))
    exit;

if (active)
    draw_sprite(sprite_index, image_index, x, y);
else
    draw_sprite(sprite_index, 0, x, y);
