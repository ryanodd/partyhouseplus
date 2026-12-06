function scr50_ArcherAttack(arg0, arg1)
{
    var victim = arg0;
    var victimType = arg1;
    
    if (!instance_exists(victim))
        exit;
    
    attackTimer = 16;
    
    with (o50_Game)
        scrSfx(soundArcherAttack, 40, false, false);
    
    var d = scrIRandomRange(damageMin, damageMax);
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
        var victimFlight = 0;
        victimX = victim.x + 16;
        victimY = victim.y + 16;
        victimHeight = 0;
    }
    
    var aimDirection = point_direction(x, (y - 4) + flightY, victimX, victimY);
    
    if (x <= victimX)
        faceDirection = 1;
    else
        faceDirection = -1;
    
    var arrow = instance_create(x, (y - 4) + flightY, o50_ArrowShot);
    
    with (arrow)
    {
        direction = aimDirection;
        speed = 6;
        damage = d;
        team = other.team;
        targetHeight = victimHeight;
    }
}
