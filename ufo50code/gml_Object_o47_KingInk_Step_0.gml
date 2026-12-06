if (image_index > 2)
{
    image_speed = 0;
    image_index = 2;
}

if (y > 174)
{
    var _fx = scrFX(s47_ExplosionSmall, 1, x, y);
    _fx.depth = -100;
    instance_destroy();
}
