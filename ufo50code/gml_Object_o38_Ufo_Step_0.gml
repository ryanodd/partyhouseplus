if (global.g38_fuel > 0)
    fuel = global.g38_fuel;
else
    fuel = global.g38_coin;

if (fuel > 0)
{
    grav = gravOrig;
    ySpeedMax = ySpeedMaxOrig;
}
else
{
    grav = gravNoFuel;
    ySpeedMax = ySpeedMaxNoFuel;
}

event_inherited();
scr38_Player();

if (state == 0)
{
    if (fire1pressed)
    {
        if (!verify(slash))
        {
            with (o38_Mas)
                scrSfx(soundUFOSlash, 40);
            
            slash = instance_create(x + (10 * tdir), y, oUFOSlash);
            slash.face = tdir;
            slash.dad = id;
            slash.type = gameNum;
            
            with (slash)
                event_user(0);
            
            if (global.g38_item[ITEM_PSYCHO_BEAM])
            {
                beam = instance_create(x + (16 * tdir), y, o38_UFOwpnA);
                beam.face = tdir;
                beam.dad = id;
            }
            
            if (global.g38_item[ITEM_MIRROR_SLASH])
            {
                slash2 = instance_create(x - (10 * tdir), y, oUFOSlash);
                slash2.face = -tdir;
                slash2.dad = id;
                slash2.type = gameNum;
                slash2.flip = true;
                
                with (slash2)
                    event_user(0);
            }
            
            if (global.g38_item[ITEM_HOMING_MISSILES] && instance_number(o38_UFOwpnC) < 2)
                instance_create(x, y + 8, o38_UFOwpnC);
            
            if (global.g38_item[ITEM_LASER_SHOT] && instance_number(o38_UFOwpnD) < 4)
            {
                laserDir *= -1;
                var laser = instance_create(x + (4 * tdir), y + (8 * laserDir), o38_UFOwpnD);
                laser.xdir = tdir;
                laser.ydir = laserDir;
            }
            
            if (ySpeed > 0.4)
                ySpeed -= 0.3;
        }
    }
    
    if (holdDown && ySpeed == 1.3)
    {
        if (ySpeedXtra == 0)
            ySpeedXtra = 0.11;
        else if (ySpeedXtra < 0.5)
            ySpeedXtra = min(ySpeedXtra * 1.1, 0.5);
    }
    else if (ySpeedXtra > 0.05)
    {
        ySpeedXtra *= 0.9;
    }
    else
    {
        ySpeedXtra = 0;
    }
    
    if (canLand)
    {
        if (abs(xSpeed + xSpeedXtra) < 0.5 && damaged == 0 && (ySpeed + ySpeedXtra) > 0 && (ySpeed + ySpeedXtra) < 0.8)
        {
            if (collision_line(x, y, x, y + 32, oBlockPar, 0, 0))
            {
                if (!safeLand)
                {
                    if (tSafeLand > 0)
                        tSafeLand--;
                    else
                        safeLand = true;
                }
                
                if (safeLand)
                {
                    xSafeLand = floor(x / 16) * 16;
                    ySafeLand = ceil(y / 8) * 8;
                    var wsafe = 0;
                    
                    while (!position_meeting(xSafeLand, ySafeLand, oBlockPar))
                    {
                        ySafeLand += 8;
                        
                        if (wsafe++ >= 8)
                            break;
                    }
                }
            }
            else if (tSafeLand < tSafeLandMax)
            {
                if (abs(ySpeed + ySpeedXtra) > 0.3)
                    tSafeLand++;
            }
            else
            {
                safeLand = false;
            }
            
            var landGround = instance_position(x, y + 3 + ySpeed, oBlockPar);
            
            if (!verify(landGround))
                landGround = instance_position(x - 1, y + 3 + ySpeed, oBlockPar);
            
            if (verify(landGround))
            {
                if (parasiteNum == 0)
                {
                    with (o38_Mas)
                        scrSfx(soundUFOLand, 50);
                }
                else
                {
                    with (o38_Mas)
                        scrSfx(soundParasiteJump, 50);
                }
                
                var yLand;
                
                if (landGround.object_index == o38_BlockFragile)
                    yLand = -20;
                else if (landGround.object_index == o38_Fakewall)
                    yLand = -12;
                else
                    yLand = -4;
                
                y = landGround.y + yLand;
                var wsafe = 0;
                
                if (place_meeting(x - 1, y, oBlockPar))
                {
                    while (place_meeting(x - 1, y, oBlockPar))
                    {
                        x++;
                        
                        if (wsafe++ >= 8)
                            break;
                    }
                }
                else if (place_meeting(x + 1, y, oBlockPar))
                {
                    while (place_meeting(x + 1, y, oBlockPar))
                    {
                        x--;
                        
                        if (wsafe++ >= 8)
                            break;
                    }
                }
                
                var isa = instance_create(x, y, o38_Isa);
                isa.state = 1;
                isa.face = tdir;
                isa.ySpeed = -1;
                
                if (!global.g38_item[ITEM_LEGENDARY_ARMOR])
                    isa.sprite_index = s38_IsaRun;
                else
                    isa.sprite_index = s38_IsaRunB;
                
                with (o38_Mas)
                    p1 = isa;
                
                var parku = instance_create(x, y, o38_UfoParked);
                
                if (global.g38_item[ITEM_LEGENDARY_ARMOR])
                    parku.sprite_index = sUFOArmor;
                
                instance_destroy();
                exit;
            }
        }
        else if (tSafeLand < tSafeLandMax)
        {
            if (abs(ySpeed + ySpeedXtra) > 0.3)
                tSafeLand++;
        }
        else
        {
            safeLand = false;
        }
    }
}
else if (state == 1)
{
    if (fire2)
    {
        ySpeed = thrust;
        state = 0;
    }
}

if (parasiteNum > 0)
{
    if (parasiteNum == 1)
    {
        if (ySpeed < -0.9)
            ySpeed = -0.9;
    }
    else if (parasiteNum == 2)
    {
        if (ySpeed < -0.6)
            ySpeed = -0.6;
    }
    else if (ySpeed < -0.3)
    {
        ySpeed = -0.3;
    }
}

var wall = instance_place(x, y, oBlockPar);
var enemy = instance_place(x, y, oEnemy);
var harm = instance_place(x, y, o38__hazard);

if (verify(wall))
{
    var wsafe = 0;
    
    while (place_meeting(x, y, oBlockPar))
    {
        xx -= (xSpeed + xSpeedXtra);
        yy -= (ySpeed + ySpeedXtra);
        x = round(xx);
        y = round(yy);
        
        if (wsafe++ >= 8)
            break;
    }
    
    xx = x;
    yy = y;
    xSpeedXtra = 0;
    ySpeedXtra = 0;
    var wallBounce = 0;
    var dmgSpeed = 0;
    
    if (place_meeting(x - 1, y, oBlockPar) || place_meeting(x + 1, y, oBlockPar))
    {
        xSpeed = -xSpeed * 1.3;
        dmgSpeed = abs(xSpeed + xSpeedXtra);
        wallBounce++;
    }
    
    if (place_meeting(x, y - 1, oBlockPar) || place_meeting(x, y + 1, oBlockPar))
    {
        ySpeed = -ySpeed * 1.3;
        dmgSpeed = abs(ySpeed + ySpeedXtra);
        wallBounce++;
    }
    
    if (wallBounce == 0)
    {
        xSpeed = -xSpeed;
        ySpeed = -ySpeed;
        dmgSpeed = max(abs(xSpeed + xSpeedXtra), abs(ySpeed + ySpeedXtra));
    }
    
    if (global.g38_fuel == 0 && global.g38_coin == 0)
    {
        with (instance_create(x, y - 12, o38_HPfloat))
            str = "-99";
        
        death = true;
    }
    else if (damaged == 0)
    {
        global.g38_lives -= 1;
        
        with (instance_create(x, y - 12, o38_HPfloat))
            str = "-1";
        
        if (global.g38_lives < 1)
        {
            death = true;
        }
        else
        {
            with (o38_Mas)
                scrSfx(soundUFODamage, 50);
            
            scrFFrame(8);
            damaged = 60;
            flash = true;
        }
    }
}
else if (verify(enemy))
{
    if (damaged == 0 && enemy.canDamage)
    {
        var damDeal = enemy.damageValue;
        
        if (global.g38_item[ITEM_LEGENDARY_ARMOR])
            damDeal = ceil(damDeal * 0.5);
        
        global.g38_lives -= damDeal;
        
        with (instance_create(x, y - 12, o38_HPfloat))
            str = "-" + string(damDeal);
        
        if (global.g38_lives < 1)
        {
            death = true;
        }
        else
        {
            with (o38_Mas)
                scrSfx(soundUFODamage, 50);
            
            scrFFrame(8);
            damaged = 60;
            flash = true;
        }
    }
}
else if (verify(harm))
{
    if (damaged == 0 && harm.damageValue != 0)
    {
        var damDeal = harm.damageValue;
        
        if (global.g38_item[ITEM_LEGENDARY_ARMOR])
            damDeal = ceil(damDeal * 0.5);
        
        global.g38_lives -= damDeal;
        
        with (instance_create(x, y - 12, o38_HPfloat))
            str = "-" + string(damDeal);
        
        with (harm)
        {
            if (deletable)
                instance_destroy();
        }
        
        if (global.g38_lives < 1)
        {
            death = true;
        }
        else
        {
            with (o38_Mas)
                scrSfx(soundUFODamage, 50);
            
            scrFFrame(8);
            damaged = 60;
            flash = true;
        }
    }
}

if (!scrOnScreenEx)
    death = true;

if (death)
{
    with (o38_Mas)
        scrSfx(soundUFODie, 80);
    
    global.g38_lives = 0;
    var fx = instance_create(x, y, o38_FxCluster);
    fx.explosionType = 1;
    fx.stepMax = 10;
    
    with (oUFOSlash)
        instance_destroy();
    
    instance_destroy();
    exit;
}
