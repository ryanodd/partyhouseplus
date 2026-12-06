function scr35_PlayerHit(arg0, arg1, arg2)
{
    var _dest = doDestroy;
    var _strike = id;
    var _struck = arg2;
    var _hp = o35_Game.hp;
    
    if (o35_Game.hp > 0)
    {
        with (_struck)
        {
            if ((leftCount > 0 || rightCount > 0) && _strike.canBeDodged && tiredCount == 0)
            {
                var _hop = false;
                
                if (leftCount > 0)
                {
                    hopCount = -hopCountMax;
                    hopSpeed = hopSpeedMax;
                    _hop = true;
                }
                else if (rightCount > 0)
                {
                    hopCount = hopCountMax;
                    hopSpeed = hopSpeedMax;
                    _hop = true;
                }
                
                if (_hop)
                {
                    with (o35_Game)
                        scrSfx(soundPlayerDodge, 25);
                    
                    rightCount = -5;
                    leftCount = -5;
                    downCount = -10;
                }
                
                alarm[0] = -1;
                walkToggle = false;
                exit;
            }
            
            if (state < 0)
                exit;
            
            if (o35_Game.isShielded > 0)
            {
                o35_Game.isShielded = max(o35_Game.isShielded - (arg0 * 0.5), 0);
                
                if (o35_Game.isShielded == 0)
                {
                    with (scrTextPopup(x, y, scrString("spell_cast_shield_popup"), 60))
                        depth = -1000;
                }
                
                break;
            }
            else if (img == 3 && _strike.canBeBlocked && hasShield)
            {
                with (o35_Game)
                    scrSfx(soundPlayerBlock, 60);
                
                state = UnknownEnum.Value_3;
                animCount = 10;
                stamCount = stamCountMax;
                o35_Game.stam -= max(1, arg1 - shieldStam);
                shieldDura = max(shieldDura - arg0, 0);
                
                if (shieldDura == 0 && hasShield)
                {
                    shieldDura = -1;
                    hasShield = false;
                    shield_index = -1;
                    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "shield_break");
                }
                
                if (hurtGainMP)
                    o35_Game.mp = min(o35_Game.mp + 2, o35_Game.mpMax);
                
                if (!_dest)
                    _strike.alarm[0] = 60;
            }
            else if (hopCount == 0 || !_strike.canBeDodged)
            {
                if (state != UnknownEnum.Value_2 || hurtMeMore)
                    o35_Game.hp = max(o35_Game.hp - max(1, (arg0 * (hurtMeMore + 1)) - myDefense), 0);
                else
                    o35_Game.hp = max(o35_Game.hp - ceil(max(0, arg0 - myDefense) * 0.5), 0);
                
                o35_Game.combatStartHp -= 2;
                
                if (mainReplacer && weapon_index == -1)
                    o35_Game.eggHatchTime++;
                
                if (counterPoison)
                {
                    for (var _i = 0; _i <= 180; _i += 45)
                    {
                        with (instance_create(x, y, oFX_CloudPuff))
                        {
                            depth = other.depth - 1;
                            alarm[0] = 60;
                            hspeed = lengthdir_x(3, _i);
                            vspeed = lengthdir_y(3, _i) + 1;
                            friction = 0.1;
                            owner = other.id;
                        }
                    }
                    
                    with (o35__Enemy)
                    {
                        if (point_distance(x, y, other.x, other.y) < 64 && inForeground && poisonImmune == 0)
                            isPoisoned += other.counterPoison;
                    }
                }
                
                state = UnknownEnum.Value_2;
                animState = 0;
                img = 14;
                animCount = 4;
                
                with (o35_Game)
                    scrSfx(soundPlayerDamage, 60);
                
                stamCount = stamCountMax;
                o35_Game.stam = max(o35_Game.stam - 4, 0);
                
                if (!_dest)
                    _strike.alarm[0] = 60;
            }
            else
            {
                _dest = false;
            }
        }
    }
    
    if (_dest)
        instance_destroy();
    
    return o35_Game.hp < _hp;
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_3
}
