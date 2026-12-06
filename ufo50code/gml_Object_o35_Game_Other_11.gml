if (spellID != -1)
{
    if (soundSpell[spellID] != -4)
        scrSfx(soundSpell[spellID], 70);
}

switch (spellID)
{
    case UnknownEnum.Value_0:
        if (gameState == UnknownEnum.Value_1)
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_map_combat");
            break;
        }
        
        gameState = UnknownEnum.Value_8;
        scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_map");
        break;
    
    case UnknownEnum.Value_1:
        var _hit = false;
        
        if (instance_exists(o35__Enemy))
        {
            with (o35__Enemy)
            {
                var _hitby = instance_nearest(x, y, o35_Player);
                
                if (abs(x - _hitby.x) <= 32 && y > 108 && state != UnknownEnum.Value_7 && state != UnknownEnum.Value_8 && hp > 0)
                {
                    state = UnknownEnum.Value_3;
                    scr35_EnemyHit(id, -4, 10);
                    _hit = true;
                }
            }
            
            if (!_hit)
                scrTextPopup(camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 162, scrString("strike_miss"), 60);
            
            if (instance_exists(o35_Player))
            {
                with (scrFX(s35_pStrike1, 0.6, o35_Player.x, room_height - 64))
                    image_yscale = -2;
            }
        }
        else
        {
            with (o35__EnemyMap)
            {
                if (mx == (other.pX + lengthdir_x(1, other.pDir)) && my == (other.pY + lengthdir_y(1, other.pDir)))
                {
                    if (damageTaken < 30)
                    {
                        damageTaken += (damageTaken + (10 + o35_Game.statWIS));
                        _hit = true;
                    }
                }
            }
            
            if (pX == 15 && pY == 14 && pDir == 180)
            {
                var _str = scrStringManual("game_meta_message_35", 0);
                _str = string_line_breaks(_str, 26, 3);
                var _h = scrDrawTextBoxGetHeight(_str, 32, 16, 3);
                scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, _h, -10, _str[0], _str[1], _str[2]);
            }
            else if (!_hit)
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_pierce_miss");
            }
            else
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_pierce_hit");
            }
            
            with (scrFX(s35_pStrike1, 0.6, room_width / 2, room_height - 64))
                image_yscale = -2;
        }
        
        break;
    
    case UnknownEnum.Value_2:
        isShielded = max(15, statWIS * 2);
        scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_shield");
        break;
    
    case UnknownEnum.Value_3:
        var _enemyBlast = false;
        
        with (o35__Enemy)
        {
            _enemyBlast = true;
            break;
        }
        
        if (_enemyBlast)
        {
            with (o35_Player)
            {
                if (state >= 0 && mainBody)
                    instance_create(x, y, o35_pFireball);
            }
            
            break;
        }
        
        if (!scr35_TileCheckSolid(map[pX + lengthdir_x(1, pDir)][pY + lengthdir_y(1, pDir)]) && !_enemyBlast)
        {
            with (instance_create(pX, pY, o35_iFireball))
            {
                visible = true;
                alarm[0] = 10;
                ox = other.pX;
                oy = other.pY;
                moveDir = other.pDir;
                event_perform(ev_alarm, 0);
                ox = other.pX;
                oy = other.pY;
            }
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_fireball");
        }
        else if (!_enemyBlast)
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_fireball_wall");
            hp -= 16;
        }
        
        break;
    
    case UnknownEnum.Value_4:
        var _enemyWhirl = false;
        
        with (o35__Enemy)
        {
            _enemyWhirl = true;
            break;
        }
        
        if (_enemyWhirl)
        {
            with (o35_Player)
            {
                if (state >= 0 && mainBody)
                    instance_create(x, y, o35_pWhirlwind);
            }
            
            break;
        }
        
        if (!scr35_TileCheckSolid(map[pX + lengthdir_x(1, pDir)][pY + lengthdir_y(1, pDir)]) && !_enemyWhirl)
        {
            with (instance_create(pX, pY, o35_iWhirlwind))
            {
                visible = true;
                alarm[0] = 10;
                ox = other.pX + lengthdir_x(1, other.pDir);
                oy = other.pY + lengthdir_y(1, other.pDir);
                moveDir = other.pDir;
                event_perform(ev_alarm, 0);
                ox = other.pX;
                oy = other.pY;
            }
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_whirlwind");
        }
        else if (!_enemyWhirl)
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_whirlwind_fail");
        }
        
        break;
    
    case UnknownEnum.Value_5:
        var _enemyFreeze = false;
        
        with (o35__Enemy)
        {
            if (isFrozen != -1)
                isFrozen = 240;
            
            _enemyFreeze = true;
            
            with (instance_create(x, y, oFX_TimedSprite))
            {
                sprite_index = s35_fpElement;
                image_index = 15;
                image_speed = 0;
                depth = other.depth - 5;
                alarm[0] = 60;
                flicker = true;
            }
        }
        
        if (_enemyFreeze)
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_ice_block_combat");
        }
        else if (map[pX + lengthdir_x(1, pDir)][pY + lengthdir_y(1, pDir)] == "0" && !_enemyFreeze)
        {
            with (instance_create(pX, pY, o35_iIceBlock))
            {
                ox = other.pX + lengthdir_x(1, other.pDir);
                oy = other.pY + lengthdir_y(1, other.pDir);
            }
            
            with (o35__EnemyMap)
            {
                if (mx == (other.pX + lengthdir_x(1, other.pDir)) && my == (other.pY + lengthdir_y(1, other.pDir)))
                    isFrozen = 10;
            }
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_ice_block_map");
        }
        else if (!_enemyFreeze)
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_ice_block_fail");
        }
        
        break;
    
    case UnknownEnum.Value_6:
        with (o35__Enemy)
        {
            if (place_meeting(x, y + 16, o35_Player) && inForeground)
            {
                isBurning = 3;
                break;
            }
        }
        
        if (map[pX + lengthdir_x(1, pDir)][pY + lengthdir_y(1, pDir)] == "t" && currentEnviron == 0)
        {
            map[pX + lengthdir_x(1, pDir)][pY + lengthdir_y(1, pDir)] = "T";
            
            with (instance_create(pX, pY, o35_iTorch))
            {
                ox = other.pX + lengthdir_x(1, other.pDir);
                oy = other.pY + lengthdir_y(1, other.pDir);
            }
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_spark_torch");
        }
        else
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_spark");
        }
        
        flashCount = 20;
        flashCol = global.palette[3];
        break;
    
    case UnknownEnum.Value_7:
        if (instance_exists(o35__Enemy))
        {
            var _hitfoe = 0;
            
            with (o35__Enemy)
            {
                if (place_meeting(x, y + 16, o35_Player) || abs(x - o35_Player.x) < 64)
                {
                    isSlowed = 120;
                    _hitfoe++;
                }
            }
            
            if (_hitfoe == 0)
            {
            }
            else
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_slow");
            }
        }
        else
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_nothing");
        }
        
        break;
    
    case UnknownEnum.Value_8:
        var _hitfoe = 0;
        
        if (instance_exists(o35__Enemy))
        {
            with (o35__Enemy)
            {
                if (place_meeting(x, y + 16, o35_Player) || abs(x - o35_Player.x) < 48)
                {
                    isSilenced = o35_Game.statWIS * 10;
                    _hitfoe++;
                }
            }
            
            if (_hitfoe == 0)
            {
            }
            else
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_silence");
            }
        }
        else
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_nothing");
        }
        
        break;
    
    case UnknownEnum.Value_9:
        isInvisible = 10 + statWIS;
        break;
    
    case UnknownEnum.Value_10:
        if (instance_exists(o35__Enemy))
        {
            with (o35_Player)
            {
                if (state >= 0 && mainBody)
                {
                    with (instance_create(x, y, o35_Player))
                    {
                        x -= (sign(x - 192) * 64);
                        mainBody = false;
                        state = UnknownEnum.Value_0;
                        alarm[1] = 1200;
                    }
                }
            }
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_double");
        }
        else
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_nothing");
        }
        
        break;
    
    case UnknownEnum.Value_11:
        isHasted = 50;
        break;
    
    case UnknownEnum.Value_12:
        var _x = pX + lengthdir_x(1, pDir);
        var _y = pY + lengthdir_y(1, pDir);
        
        if (map[_x][_y] == "%")
        {
            map[_x][_y] = "8";
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_gate");
        }
        else
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_nothing");
        }
        
        break;
    
    case UnknownEnum.Value_13:
        var _enemyStrike = false;
        
        with (o35__Enemy)
        {
            if (lightningImmune)
            {
                scrTextPopup(x, y, scrStringFormat("{}!", scrString("status_immune")), 60);
            }
            else
            {
                hp = max(hp - ((15 + o35_Game.statWIS) * 2), 0);
                state = UnknownEnum.Value_4;
                sprite_index = spriteHurt;
                animState = 0;
                animCount = 10;
                stunCount = stunCountLong;
            }
            
            with (instance_create(x, y, oFX_TimedSprite))
            {
                sprite_index = s35_Lightning;
                alarm[0] = 60;
                flicker = true;
                image_xscale = scrChoose(1, -1);
            }
            
            _enemyStrike = true;
        }
        
        if (_enemyStrike)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_lightning_storm_combat");
        
        if (map[pX + lengthdir_x(1, pDir)][pY + lengthdir_y(1, pDir)] == "0" && !_enemyStrike)
        {
            with (o35__EnemyMap)
            {
                if ((mx == (other.pX + lengthdir_x(1, other.pDir)) && my == (other.pY + lengthdir_y(1, other.pDir))) || (mx == (other.pX + lengthdir_x(2, other.pDir)) && my == (other.pY + lengthdir_y(2, other.pDir))))
                {
                    damageTaken += (15 + (o35_Game.statWIS * 2));
                    
                    with (scrFX(s35_Lightning, 0.1, room_width / 2, room_height - 24 - (16 * point_distance(mx, my, other.pX, other.pY))))
                        image_xscale = scrChoose(1, -1);
                    
                    _enemyStrike = true;
                }
            }
            
            if (!_enemyStrike)
            {
                with (scrFX(s35_Lightning, 0.1, room_width / 2, room_height - 24))
                    image_xscale = scrChoose(1, -1);
            }
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_lightning_storm_map");
        }
        else if (!_enemyStrike)
        {
            with (scrFX(s35_Lightning, 0.1, room_width / 2, room_height - 56))
            {
                depth = 10;
                image_xscale = scrChoose(1, -1);
            }
            
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "spell_cast_lightning_storm_wall");
        }
        
        break;
    
    case UnknownEnum.Value_14:
        hp = min(hp + floor(hpMax * 0.25), hpMax);
        break;
    
    case UnknownEnum.Value_15:
        hp = min(hp + floor(hpMax * 0.6), hpMax);
        break;
    
    case UnknownEnum.Value_16:
        if (!isFlying)
            isFlying = 10;
        else
            isFlying = 0;
        
        break;
    
    default:
        spellName = scrString("spell_invalid");
        break;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_14,
    Value_15,
    Value_16
}
