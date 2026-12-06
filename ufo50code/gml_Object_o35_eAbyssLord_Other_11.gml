sprite_index = spriteIdle;

if (moveCount < 40)
    timeToReact = false;

if (moveCount > 0)
{
    moveCount -= 1;
}
else
{
    moveCount = 200;
    state = scrChoose(UnknownEnum.Value_1, UnknownEnum.Value_2);
}

switch (fightMode)
{
    case 0:
        spriteIdle = s35_eAbyssLordRuby;
        spriteBlock = s35_eAbyssLordRubyBlock;
        spriteHurt = s35_eAbyssLordRubyHurt;
        y = approach(y, 152, 2);
        x = approach(x, 192 + lengthdir_y(1, generalTimer * 2) + (lengthdir_x(1, generalTimer / 3) * sign(((generalTimer div 100) % 2) - 0.5)) + lengthdir_x(16, generalTimer * 1.2), 4);
        mask_index = s35_eBoxHumanoid;
        break;
    
    case 1:
        spriteIdle = s35_eAbyssLordEmeraldFloat;
        spriteBlock = s35_eAbyssLordEmeraldBlock;
        spriteHurt = s35_eAbyssLordEmeraldHurt;
        spriteAttack[0] = s35_eAbyssLordEmeraldBite;
        spriteAttack[1] = s35_eAbyssLordEmeraldCast2;
        spriteAttack[2] = s35_eAbyssLordEmeraldCast;
        y = approach(y, 92 + (sign(lengthdir_y(1, generalTimer * 5)) * 16) + lengthdir_y(8, generalTimer), 2);
        x = approach(x, clamp(192 + (sign(lengthdir_x(1, generalTimer)) * 32), 144, 240), 2);
        
        if (!inForeground && jumpInTime == 0)
        {
            state = UnknownEnum.Value_7;
            animCount = 30;
        }
        
        mask_index = s35_eBoxSmall;
        break;
    
    case 2:
        spriteIdle = s35_eAbyssLordSapphire;
        spriteBlock = s35_eAbyssLordSapphireBlock;
        spriteHurt = s35_eAbyssLordSapphireHurt;
        spriteAttack[0] = s35_eAbyssLordSapphireBite;
        y = approach(y, 108 + (sign(lengthdir_x(1, generalTimer * 4)) * 16), 1);
        x = approach(x, 192, 1);
        
        if (inForeground && jumpInTime == 0)
        {
            state = UnknownEnum.Value_8;
            animCount = 30;
        }
        
        repeat (4)
        {
            if (instance_number(o35__Enemy) < 5)
            {
                var _spawnBG = 0;
                var _pos = -1;
                
                with (o35__Enemy)
                {
                    if (id != other.id && object_index != o35_eAbyssLordHand && object_index != o35_eAbyssLordGem)
                    {
                        if (inForeground)
                            _spawnBG++;
                        
                        if (x < 192 && _spawnBG != 2)
                            _pos = 1;
                    }
                }
                
                with (instance_create(192 + (48 * _pos), -96, o35_eSapphireGuard))
                {
                    inForeground = _spawnBG < 2;
                    isWhirled = 90 + (_spawnBG * 5);
                    hpMax = 100;
                    image_speed = 0.5;
                }
            }
            else
            {
                break;
            }
        }
        
        break;
    
    case 3:
        if (!isFrozen)
            spriteHurt = scrChoose(s35_eAbyssLordRubyHurt, s35_eAbyssLordEmeraldHurt, s35_eAbyssLordSapphireHurt);
        
        spriteIdle = ((generalTimer % 4) < 2) ? s35_eAbyssLordEmeraldFloat : s35_eAbyssLordGrayFloat;
        spriteBlock = s35_eAbyssLordEmeraldBlock;
        spriteAttack[0] = ((generalTimer % 4) < 2) ? s35_eAbyssLordSapphireBite : s35_eAbyssLordEmeraldBite;
        spriteAttack[1] = s35_eAbyssLordEmeraldCast2;
        spriteAttack[2] = s35_eAbyssLordEmeraldCast;
        y = approach(y, 92 + (sign(lengthdir_y(16, generalTimer * 3)) * 16), 2);
        x = approach(x, 192 + (sign(lengthdir_y(16, generalTimer * 2)) * 16) + lengthdir_x(64, generalTimer / 2), 2);
        
        if (!inForeground && jumpInTime == 0)
        {
            state = UnknownEnum.Value_7;
            animCount = 30;
        }
        
        mask_index = s35_eBoxSmall;
        spriteAttack[1] = s35_eAbyssLordEmeraldCast;
        canBlock = false;
        break;
    
    case 4:
        y = approach(y, 92 + (sign(lengthdir_y(16, generalTimer * 3)) * 16), 2);
        x = approach(x, 192 + (sign(lengthdir_y(16, generalTimer * 2)) * 16) + lengthdir_x(64, generalTimer / 2), 2);
        spriteIdle = s35_eAbyssLordShadow;
        spriteHurt = s35_eAbyssLordShadowHurt;
        spriteAttack[1] = s35_eAbyssLordShadowCast;
        spriteAttack[2] = s35_eAbyssLordShadowCast;
        canBlock = false;
        break;
}

z = (camera_get_view_y(view_get_camera(0)) + 216) - 64 - (16 * !inForeground) - y;

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_7 = 7,
    Value_8
}
