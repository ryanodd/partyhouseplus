if (hp < 1)
{
    if (!deathSoundPlay)
    {
        scrSfx(sfx_die06, 80);
        deathSoundPlay = true;
    }
    
    if (top < sprite_height)
    {
        top += 1;
    }
    else
    {
        instance_create(x - 8, y - 8, o25__Food);
        instance_create(x, y - 8, o25__Food);
        instance_create(x + 8, y - 8, o25__Food);
        instance_create(x - 8, y, o25__Food);
        instance_create(x, y, o25__Food);
        instance_create(x + 8, y, o25__Food);
        instance_create(x - 8, y + 8, o25__Food);
        instance_create(x, y + 8, o25__Food);
        instance_create(x + 8, y + 8, o25__Food);
        instance_destroy();
    }
}

if (hp < hpPrev)
{
    scrSfx(soundDamage[scrIRandomRange(0, 6)], 70, false, false);
    hpPrev = hp;
}

if (shakeCount > 0)
{
    shakeCount -= 1;
    x = origX + randSpace(2);
    y = origY + randSpace(2);
}
else
{
    x = origX;
    y = origY;
}
