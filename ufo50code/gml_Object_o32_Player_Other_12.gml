if (!active)
    exit;

life--;
lifeCharge = 0;
tIframes = 60;
tDamaged = tIframes;
tCollisionShakeX = 5;
tCollisionShakeY = 5;

if (life > 0)
{
    with (o32_Mas)
    {
        statePortrait = PORTRAIT_BONK;
        tPortrait = 0;
    }
}
else
{
    with (o32_Mas)
    {
        if (!other.drowned)
            scrSfx(soundPlayerDie1, 80);
        
        statePortrait = PORTRAIT_ON_FIRE;
        stepPortrait = 0;
        tPortrait = 0;
    }
    
    scrInputClear();
    tIframes = 6000;
    death = true;
    
    if (instance_exists(o32_Mas) && !o32_Mas.metaTrigger && instance_exists(instance_place(x, y, o32_MetaSecret)))
        o32_Mas.metaTrigger = true;
}
