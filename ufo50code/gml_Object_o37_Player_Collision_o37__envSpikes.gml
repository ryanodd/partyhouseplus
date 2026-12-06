if (invincibility == 0 && hp > 0)
{
    var dam = scr37_DamCalc(other.damage);
    o37_Game.meatTime -= dam * 60;
    obj = instance_create(x, y, o37_fxDam);
    obj.val = floor(dam);
    invincibility = 12;
    blink = 12;
    alarm[11] = 1;
    
    if (o37_Game.meatTime > 0)
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundPilotDamage, 60);
    }
    else
    {
        muteBGM();
        
        if (verify(o37_Game))
            scrSfx(o37_Game.soundPilotDie, 80);
        
        hp = 0;
        moveCount = 120;
        alarm[10] = 1;
    }
    
    with (other)
    {
        if (destroyOnImpact)
            instance_destroy();
    }
}
