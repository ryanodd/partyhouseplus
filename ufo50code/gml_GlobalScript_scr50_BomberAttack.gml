function scr50_BomberAttack(arg0, arg1)
{
    var victim = arg0;
    var victimType = arg1;
    
    if (!instance_exists(victim))
        exit;
    
    attackTimer = 48;
    var d = scrIRandomRange(damageMin, damageMax);
    
    if (victim.type == PRIESTS)
        d = 2;
    
    if (victim.type == BOMBERS)
        d = floor(d / 3);
    
    if (victim.type == SOLDIERS)
        d++;
    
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
    
    var bomb = instance_create(x, (y - 4) + flightY, o50_Bomb);
    
    with (bomb)
    {
        direction = aimDirection;
        speed = 3;
        damage = d;
        team = other.team;
        targetHeight = victimHeight;
        
        if (other.team == 2)
            sprite_index = s50_BombBlue;
    }
}
