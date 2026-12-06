if (!sfxTrig)
{
    if (yDrop > 10)
    {
        scrSfx(o39__Game.soundAttackKillerKillB, 50);
        sfxTrig = true;
    }
}

if (miscCount > 0)
{
    miscCount -= 1;
}
else
{
    yDrop += 1;
    
    if (yDrop >= sprite_height)
        instance_destroy();
    
    miscCount = miscCountMax;
}

xShake = rand(0, 2) - 1;
yShake = rand(0, 2) - 1;
