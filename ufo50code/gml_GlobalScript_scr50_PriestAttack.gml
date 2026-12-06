function scr50_PriestAttack(arg0, arg1)
{
    var victim = arg0;
    var victimType = arg1;
    
    if (!instance_exists(victim))
        exit;
    
    var burst = scrFX(s50_Burst, 0.3, x, y);
    
    with (burst)
        image_xscale = other.faceDirection;
    
    attackTimer = 16;
    
    with (o50_Game)
        scrSfx(soundPriestAttack, 40, false, false);
    
    var d = scrIRandomRange(damageMin, damageMax);
    
    if (victim.type == BOMBERS)
        d = damageMax;
    
    if (victim.type == PRIESTS)
        d = ceil(d / 2);
    
    var victimX, victimY, victimHeight;
    
    if (victimType == 0)
    {
        var victimFlight = victim.flightY;
        victimX = victim.x + (victim.deltaX * 16);
        victimY = victim.y + (victim.deltaY * 16) + victimFlight;
        victimHeight = scr50_GetElevation(victim.x, victim.y);
        
        if (victimFlight <= -8)
            victimHeight = 2;
    }
    else if (victimType == 1)
    {
        victimX = victim.x + 16;
        victimY = victim.y + 16;
        victimHeight = 0;
    }
    
    var aimDirection = point_direction(x, (y - 4) + flightY, victimX, victimY);
    
    if (x <= victimX)
        faceDirection = 1;
    else
        faceDirection = -1;
    
    var fire = instance_create(x, (y - 4) + flightY, o50_FireShot);
    
    with (fire)
    {
        direction = aimDirection;
        speed = 4;
        damage = d;
        team = other.team;
        targetHeight = victimHeight;
    }
}
