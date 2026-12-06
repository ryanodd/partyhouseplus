if (step < 6)
{
    if (t++ == 3)
    {
        t = 0;
        var fx = scrFX(s46_Sparkle, 1, x + scrIRandomRange(-8, 8), y + scrIRandomRange(-8, 8));
        fx.depth = depth - 1;
        step++;
    }
}
else if (t++ == 300)
{
    instance_destroy();
}
