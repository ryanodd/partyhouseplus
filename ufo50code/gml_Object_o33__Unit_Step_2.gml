if (!instance_exists(o33_Game))
    exit;

timer++;

if (o33_Game.state == o33_Game.STATE_PLAY && o33_Game.subState == o33_Game.SUB_AIM)
    exit;

if (!dead)
{
    var cryst = collision_circle(pX, pY, radius - 1, o33_Crystal, false, true);
    
    if (cryst != -4)
    {
        scrFFrame(12);
        
        with (o33_Game)
        {
            scrSfx(soundGetCrystal, 55);
            
            if (other.player == player)
                crystalTimer = CRYSTAL_COLLECT_TIME;
            
            var crystalAmount = cryst.value;
            crystalAmount *= other.mining;
            crystals[other.player] += crystalAmount;
            crystalX = cryst.x + 8;
            crystalY = cryst.y + 8;
            crystalValue = crystalAmount;
            crystalTotal += crystalAmount;
            noCrystalMsgFlag[player] = false;
            
            with (cryst)
                instance_destroy();
        }
    }
    
    var gld = collision_circle(pX, pY, radius - 1, o33_Gold, false, true);
    
    if (gld != -4)
    {
        scrFFrame(12);
        
        with (o33_Game)
        {
            scrSfx(soundGetGold, 55);
            var goldAmount = gld.value;
            goldAmount *= other.mining;
            
            if (other.player == player)
                goldTimer = GOLD_COLLECT_TIME;
            
            gold[other.player] += goldAmount;
            goldX = gld.x + 8;
            goldY = gld.y + 8;
            goldValue = goldAmount;
            goldTotal += goldAmount;
            
            with (gld)
                instance_destroy();
        }
    }
    
    var potion = collision_circle(pX, pY, radius - 1, o33_Potion, false, true);
    
    if (potion != -4)
    {
        scrFFrame(12);
        
        if (!lifeDrain)
        {
            with (o33_Game)
                scrSfx(soundDiskHeal, 60, false, false);
            
            scr33_ChangeHP(potion.value);
        }
        else
        {
            with (o33_Game)
                scrSfx(soundDiskDamage[scrIRandom(2)], 50);
            
            scr33_ChangeHP(-4);
        }
        
        with (potion)
            instance_destroy();
    }
}

scr33_EnvironmentInteractions();
mag = sqrt((vX * vX) + (vY * vY));

if (is_array(bounceList))
{
    var n = array_length(bounceList);
    
    for (var i = 0; i < n; i++)
    {
        var disk = bounceList[i];
        var _hitDamage = false;
        var _hitPoison = false;
        var _hitDrain = false;
        var _hitStun = false;
        var _hitBolster = false;
        var _hitHeal = false;
        
        if (o33_Game.player != player)
        {
            scrFX(s33_Collision, 1/3, true_round(pX + disk.pX) / 2, true_round(pY + disk.pY) / 2);
            scrFFrame(8);
            
            if (disk.player != player)
            {
                if (disk.poisonous)
                {
                    _hitPoison = true;
                    
                    with (o33_Game)
                        damageThisTurn = true;
                    
                    poisoned = true;
                    poisonTimer = 80;
                }
                
                if ((disk.damage + disk.bolstered) > 0)
                {
                    _hitDamage = true;
                    var damageDealt = disk.damage + disk.bolstered;
                    
                    if (disk.lifeDrain)
                    {
                        _hitDrain = true;
                        
                        with (disk)
                            scr33_ChangeHP(1);
                    }
                    
                    scr33_ChangeHP(-damageDealt);
                }
                
                if (disk.stunner)
                {
                    _hitStun = true;
                    stunned = true;
                    stunTimer = 80;
                }
                
                if (disk.bolster)
                {
                    _hitBolster = true;
                    bolstered++;
                    
                    if (bolstered > MAX_BOLSTER)
                        bolstered = MAX_BOLSTER;
                    
                    bolsterTimer = 80;
                }
                
                if (disk.damage < 0)
                {
                    if (!lifeDrain)
                    {
                        _hitHeal = true;
                        scr33_ChangeHP(-disk.damage);
                    }
                    else
                    {
                        _hitDamage = true;
                        scr33_ChangeHP(-4);
                    }
                }
            }
            else
            {
                _hitDamage = true;
                scr33_ChangeHP(-1);
            }
        }
        else
        {
            scrFX(s33_Collision, 1/3, true_round(pX + disk.pX) / 2, true_round(pY + disk.pY) / 2);
            scrFFrame(12);
            
            if (disk.bolster)
            {
                _hitBolster = true;
                bolstered++;
                
                if (bolstered > MAX_BOLSTER)
                    bolstered = MAX_BOLSTER;
                
                bolsterTimer = 80;
            }
            
            if (disk.damage < 0)
            {
                if (!lifeDrain)
                {
                    _hitHeal = true;
                    scr33_ChangeHP(-disk.damage);
                }
                else
                {
                    _hitDamage = true;
                    scr33_ChangeHP(-4);
                }
            }
        }
        
        if (hp > 0)
        {
            with (o33_Game)
            {
                if (_hitDamage)
                    scrSfx(soundDiskDamage[scrIRandom(2)], 50);
                
                if (_hitDrain)
                    scrSfx(soundDiskDrained, 60, false, false);
                else if (_hitHeal)
                    scrSfx(soundDiskHeal, 60, false, false);
                else if (_hitBolster)
                    scrSfx(soundDiskBolstered, 60, false, false);
                else if (_hitPoison)
                    scrSfx(soundDiskPoisoned, 60, false, false);
                else if (_hitStun)
                    scrSfx(soundDiskStunned, 60, false, false);
            }
        }
    }
}
else if (mag >= 0.1 && instance_exists(wall))
{
    var bumper;
    
    if (instance_exists(wall.owner))
        bumper = wall.owner;
    else
        bumper = wall;
    
    if (bumper.object_index == o33_CrystalBig)
    {
        scrFFrame(8);
        
        with (o33_Game)
        {
            scrSfx(soundGetCrystal, 55);
            var crystalAmount = 1;
            crystalAmount *= other.mining;
            
            if (other.player == player)
                crystalTimer = CRYSTAL_COLLECT_TIME;
            
            crystals[other.player] += crystalAmount;
            crystalX = bumper.x + 16;
            crystalY = bumper.y + 16;
            crystalValue = crystalAmount;
            crystalTotal += crystalAmount;
            noCrystalMsgFlag[player] = false;
        }
        
        with (bumper)
        {
            hitTimer = 60;
            resources--;
        }
    }
    else if (bumper.object_index == o33_GoldBoulder)
    {
        scrFFrame(8);
        
        with (o33_Game)
        {
            scrSfx(soundGetGold, 55);
            var goldAmount = 1;
            goldAmount *= other.mining;
            
            if (other.player == player)
                goldTimer = GOLD_COLLECT_TIME;
            
            gold[other.player] += goldAmount;
            goldX = bumper.x + 16;
            goldY = bumper.y + 16;
            goldValue = goldAmount;
            goldTotal += goldAmount;
        }
        
        with (bumper)
        {
            hitTimer = 60;
            resources--;
        }
    }
    else if (bumper.object_index == o33_Fountain)
    {
        scrFFrame(8);
        
        if (!lifeDrain)
        {
            with (o33_Game)
                scrSfx(soundDiskHeal, 60, false, false);
            
            scr33_ChangeHP(1);
        }
        else
        {
            with (o33_Game)
                scrSfx(soundDiskDamage[scrIRandom(2)], 50);
            
            scr33_ChangeHP(-3);
        }
        
        with (bumper)
        {
            if (other.lifeDrain)
                hurtFlag = true;
            
            hitTimer = 60;
            resources--;
        }
    }
    else
    {
        scrFFrame(20);
    }
}

var hazard = collision_circle(pX, pY, radius - 1, o33_Hazard, false, true);

if (instance_exists(hazard))
{
    with (o33_Game)
        scrSfx(soundDiskDamage[scrIRandom(2)], 50);
    
    scrFFrame(8);
    vX = 0.5 * vX;
    vY = 0.5 * vY;
    scr33_ChangeHP(-1);
    scrFX(s33_ExplosionBig, 0.2, hazard.x, hazard.y);
    
    with (hazard)
        instance_destroy();
}

var explosion = collision_circle(pX, pY, radius - 1, o33_Explosion, false, true);

if (instance_exists(explosion))
{
    if (explosion.damage > 0 && explosion.player != player)
    {
        scr33_ChangeHP(-explosion.damage);
        explosion.damage = 0;
    }
}

if (hp <= 0 && !dead)
{
    with (o33_Game)
        scrSfx(soundDiskDie, 65, false, false);
    
    scrFX(s33_ExplosionBig, 0.2, x + radius, y + radius);
    dead = true;
}

if (dead)
{
    deadTimer++;
    
    if ((deadTimer % 10) == 0)
    {
        var xPos = x + radius + scrIRandomRange(-8, 8);
        var yPos = y + radius + scrIRandomRange(-8, 8);
        var fx = scrFX(s33_ExplosionBig, 0.5, xPos, yPos);
        
        with (fx)
            depth = 10;
    }
}

if (drowned)
{
    drownTimer++;
    
    if ((drownTimer % 10) == 0)
    {
        var xPos = x + radius + scrIRandomRange(-8, 8);
        var yPos = y + radius + scrIRandomRange(-8, 8);
        scrFX(s33_Bubbles, 0.5, xPos, yPos);
    }
}

if (fogged)
{
    fogTimer++;
    
    if ((fogTimer % 10) == 0 && fogTimer <= 100)
    {
        var xPos = x + radius + scrIRandomRange(-8, 8);
        var yPos = y + radius + scrIRandomRange(-8, 8);
    }
}

if (hurtTimer)
{
    hurtTimer--;
    hurtDelta -= 0.5;
}

if (poisonTimer)
    poisonTimer--;

if (bolsterTimer)
    bolsterTimer--;

if (stunTimer)
    stunTimer--;

depth = 1500 - true_round(pY);
image_index = player - 1;
