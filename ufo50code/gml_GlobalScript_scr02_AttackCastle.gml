function scr02_AttackCastle(arg0)
{
    with (o02_Game)
        scrSfx(soundCastleDamage, 85);
    
    if (arg0 == BLUE)
    {
        if (other.mode != other.MODE_ENDLESS)
            other.castleBlueHP = max(0, other.castleBlueHP - 1);
        
        other.castleBlueHurt = 64;
        var explosion = instance_create(x + 28, y, o02_Explosion);
        
        with (explosion)
            image_speed = 0.1;
        
        with (o02_Game)
        {
            if (mode != MODE_ENDLESS)
                ds_list_add(promotedUnits[RED], other.type);
        }
        
        with (o02_Game)
        {
            pointMultiplier += 1;
            
            if (turnCounter >= ENDLESS_TIER1)
                pointMultiplier += 1;
            
            if (turnCounter == ENDLESS_TIER2)
                pointMultiplier += 2;
            
            if (turnCounter == ENDLESS_TIER3)
                pointMultiplier += 4;
            
            if (turnCounter == ENDLESS_TIER4)
                pointMultiplier += 8;
            
            if (pointMultiplier > 999)
                pointMultiplier = 999;
            
            multBlink = 144;
        }
    }
    else if (arg0 == RED)
    {
        other.castleRedHP = max(0, other.castleRedHP - 1);
        other.castleRedHurt = 64;
        var explosion = instance_create(x - 29, y, o02_Explosion);
        
        with (explosion)
            image_speed = 0.1;
        
        with (o02_Game)
        {
            if (mode != MODE_ENDLESS)
                ds_list_add(promotedUnits[BLUE], other.type);
        }
    }
    
    attackedCastle = true;
    instance_destroy();
    return true;
}
