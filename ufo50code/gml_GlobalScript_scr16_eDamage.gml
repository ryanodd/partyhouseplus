function scr16_eDamage(arg0)
{
    var lpre = life;
    
    if (vulnerable)
    {
        if (object_index == o16_eStomper)
        {
            if (other.direction == 90)
            {
                life -= arg0;
                dFlash = 6;
            }
        }
        else
        {
            life -= arg0;
            dFlash = 6;
        }
    }
    
    if (life < lpre)
    {
        if (life > 0)
        {
            with (o16_Mas)
                scrSfx(soundEnemyDamage, 50);
        }
        else
        {
            if (myDeathSound != -4)
                scrSfx(myDeathSound, 55);
            
            x = round(x / 8) * 8;
            y = round(y / 8) * 8;
            
            if (myDeathFx == 1)
                instance_create(x, y, o16_FxExplosion);
            
            instance_destroy();
        }
    }
    else
    {
        with (o16_Mas)
            scrSfx(soundEnemyInvincible, 50);
    }
    
    return lpre - life;
}
