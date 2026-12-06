if (mode == 1)
{
    if (t++ >= 6)
    {
        scrSfx(sfx_toss00, 61);
        instance_create(xx, yy, spawn);
        instance_destroy();
    }
}
