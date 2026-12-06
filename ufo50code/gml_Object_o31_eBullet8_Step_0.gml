if (state == 1)
{
    if (t-- <= 0)
    {
        fx = scrFX(s31_FxSmoke, 1/3, x, y);
        fx.depth = depth;
        instance_destroy();
    }
}
