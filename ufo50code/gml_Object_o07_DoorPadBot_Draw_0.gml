if (verify(o07__Game))
{
    if (o07__Game.introPlaying != 0)
        exit;
}

draw_sprite_ext(sprite_index, img, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
var door = instance_nearest(x, y, o07_zDoor);
