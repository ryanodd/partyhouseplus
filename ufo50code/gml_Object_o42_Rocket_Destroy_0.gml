if (!deflected)
{
    if (armed)
    {
        scrSfx(o42_Game.soundExplosionBig, 70);
        
        with (o42_Game)
            screenShake = 24;
        
        var explosion = instance_create(x, y, o42_ExplosionBig);
        
        with (explosion)
        {
            fightID = other.fightID;
            imageSpeed = 1/3;
        }
    }
    else
    {
        var fx = scr42_FX(s42_SmokePuff, 0.25, x + (1 * deltaX), y + (1 * deltaY));
        
        with (fx)
            depth = 56;
    }
}
