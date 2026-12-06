if (timer++ >= 8)
{
    image_index++;
    frame++;
    timer = 0;
}

if (timer >= 4)
    visible = false;
else
    visible = true;

if (frame >= 8)
{
    var fx = scrFX(s30_PlayerDie2, 0.2, x + 16, y + 24);
    fx.depth = depth;
    instance_destroy();
}
