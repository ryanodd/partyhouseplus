acid++;

if (acid > 40)
{
    acid = 0;
    
    if (hp > 0)
    {
        with (o09__Game)
            scrSfx(soundAcidDamage, 50, false, false);
        
        scr09_DoDamageToPlayer(id, 8, true);
        
        if (hp < 1)
        {
            scr09_HitSound(1);
            event_user(0);
            
            if (faceLeft)
                hspd = 1;
            else
                hspd = -1;
            
            event_user(1);
            event_user(5);
        }
    }
}
