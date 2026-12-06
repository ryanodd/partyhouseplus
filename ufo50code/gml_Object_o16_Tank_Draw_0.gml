if (!instance_exists(dad))
    exit;

if (!(dad.warpTime > 0 && (dad.warpTime % 4) > 1))
{
    if ((dir % 90) == 0)
        draw_sprite_ext(tankSprite[mySprite], image_index, x + dad.xJitter, y + dad.yJitter, 1, 1, dir - 90, c_white, 1);
    else
        draw_sprite_ext(tankSprite[mySprite], image_index, x + dad.xJitter, y + dad.yJitter, 1, 1, dir - 135, c_white, 1);
}
