if (instance_place(x, y, o29__Fire))
{
    with (o29_Game)
        scrSfx(soundCatchFire, 40, false, false);
    
    instance_create(x, y, o29_Flame);
    instance_destroy();
}

if (instance_place(x, y, o29__ExplosionBig))
{
    instance_create(x, y, o29_Flame);
    instance_destroy();
}
