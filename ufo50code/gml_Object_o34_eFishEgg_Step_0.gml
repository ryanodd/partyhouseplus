if (state == 0)
{
    x -= 0.25;
    ySpeed += 0.1;
    y += ySpeed;
    
    if (y >= 176)
    {
        scrSfx(sfx_plop00, 50);
        xx = round(x / 16) * 16;
        scrFX(s34_Blast, 0.5, xx, 176);
        y = 512;
        state++;
    }
}
else if (state == 1)
{
    if (t++ == 20)
    {
        var fish = instance_create(xx, 176, o34_eFish);
        fish.worth = 0;
        instance_destroy();
    }
}
