if (stepped)
{
    if (footCount > 0)
    {
        footCount -= 1;
    }
    else if (life > 0)
    {
        life -= 1;
    }
    else
    {
        if (shotTrig > 0)
            scrSfx(sndCrush[scrIRandomRange(0, 2)], 65);
        
        instance_destroy();
    }
}

if (shotTrig > 0)
    shotTrig--;
