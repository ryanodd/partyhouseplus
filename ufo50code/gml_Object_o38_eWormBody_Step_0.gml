event_inherited();

if (!active)
    exit;

if (state == -1)
{
    sprite_index = dad.sprite_index;
    state = 0;
}

if (state == 1)
{
    if (t-- == 0)
    {
        var fx = scrFX(s38_ExplosionSmall, 0.5, x, y);
        fx.depth = -100 - num;
        instance_destroy();
    }
}
