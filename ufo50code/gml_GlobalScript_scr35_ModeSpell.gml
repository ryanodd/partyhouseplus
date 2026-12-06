function scr35_ModeSpell()
{
    if (spellPreTime > 0)
        spellPreTime--;
    
    if (spellTime < 1 || spellPosCount > 1 || spellPreTime == 0)
        spellTime++;
    
    if (inputDelay > 0)
        inputDelay--;
    
    var _spellPosCountPrev = spellPosCount;
    
    if (pressUp)
    {
        spellPosX[0][spellPosCount] = spellPosX[0][max(spellPosCount - 1, 0)];
        spellPosX[1][spellPosCount] = spellPosX[1][max(spellPosCount - 1, 0)];
        spellPosY[0][spellPosCount] = spellPosY[0][max(spellPosCount - 1, 0)] - 1;
        spellPosY[1][spellPosCount] = spellPosY[1][max(spellPosCount - 1, 0)] - (1 * spellMirror);
        spellString += "U";
        spellPosCount++;
    }
    else if (pressDown)
    {
        spellPosX[0][spellPosCount] = spellPosX[0][max(spellPosCount - 1, 0)];
        spellPosX[1][spellPosCount] = spellPosX[1][max(spellPosCount - 1, 0)];
        spellPosY[0][spellPosCount] = spellPosY[0][max(spellPosCount - 1, 0)] + 1;
        spellPosY[1][spellPosCount] = spellPosY[1][max(spellPosCount - 1, 0)] + (1 * spellMirror);
        spellString += "D";
        spellPosCount++;
    }
    else if (pressLeft)
    {
        spellPosY[0][spellPosCount] = spellPosY[0][max(spellPosCount - 1, 0)];
        spellPosY[1][spellPosCount] = spellPosY[1][max(spellPosCount - 1, 0)];
        spellPosX[0][spellPosCount] = spellPosX[0][max(spellPosCount - 1, 0)] - 1;
        spellPosX[1][spellPosCount] = spellPosX[1][max(spellPosCount - 1, 0)] - (1 * spellMirror);
        spellString += "L";
        spellPosCount++;
    }
    else if (pressRight)
    {
        spellPosY[0][spellPosCount] = spellPosY[0][max(spellPosCount - 1, 0)];
        spellPosY[1][spellPosCount] = spellPosY[1][max(spellPosCount - 1, 0)];
        spellPosX[0][spellPosCount] = spellPosX[0][max(spellPosCount - 1, 0)] + 1;
        spellPosX[1][spellPosCount] = spellPosX[1][max(spellPosCount - 1, 0)] + (1 * spellMirror);
        spellString += "R";
        spellPosCount++;
    }
    
    if (spellPosCount == 2)
    {
        spellName = scrString("spell_casting");
        spellCost = 0;
        spellID = -1;
    }
    
    event_user(0);
    
    if (spellTime > (12 * statWIS) || (!fire2 && !fire1 && spellTime >= 0) || spellPosX[0][max(0, spellPosCount - 1)] < -4 || spellPosX[0][max(0, spellPosCount - 1)] > 4 || spellPosX[1][max(0, spellPosCount - 1)] < -4 || spellPosX[1][max(0, spellPosCount - 1)] > 4 || spellPosY[0][max(0, spellPosCount - 1)] < -3 || spellPosY[0][max(0, spellPosCount - 1)] > 3 || spellPosY[1][max(0, spellPosCount - 1)] < -3 || spellPosY[1][max(0, spellPosCount - 1)] > 3)
    {
        if (mp >= spellCost)
        {
            event_user(1);
            mp -= spellCost;
        }
        else
        {
            with (o35_Game)
                scrSfx(soundUINope, 50);
            
            spellName = scrString("spell_nomana");
        }
        
        moved = true;
        
        if ((spellTime < 10 && spellTime > 0) || (spellPosCount == 1 && spellTime > 0))
        {
            moved = false;
            gameState = instance_exists(o35__Enemy);
            spellTime = 0;
            return false;
        }
        else if (spellTime > 0)
        {
            if (spellName != scrString("spell_invalid"))
            {
                inputDelay = 20;
                inputDelayMessage = "";
                var _exclamationPoint = "!";
                
                if (global.language == global.LANG_JAPANESE)
                    _exclamationPoint = "！";
                
                with (scrTextPopup(camera_get_view_x(view_get_camera(0)) + 192, (camera_get_view_y(view_get_camera(0)) + 216) - 16, spellName + _exclamationPoint, 60))
                    depth = -100;
            }
            else
            {
                with (o35_Game)
                    scrSfx(soundSpellCastInvalid, 50);
                
                inputDelay = 20;
                inputDelayMessage = "";
                var _exclamationPoint = "!";
                
                if (global.language == global.LANG_JAPANESE)
                    _exclamationPoint = "！";
                
                with (scrTextPopup(camera_get_view_x(view_get_camera(0)) + 192, (camera_get_view_y(view_get_camera(0)) + 216) - 16, spellName + _exclamationPoint, 60))
                    depth = -100;
                
                with (instance_create(camera_get_view_x(view_get_camera(0)) + 51, (camera_get_view_y(view_get_camera(0)) + 216) - 16 - mpMax, oFX_TimedSprite))
                {
                    sprite_index = s35_SpellFailX;
                    flicker = true;
                    depth = -10000;
                }
                
                mp = max(mp - 2, 0);
            }
        }
        
        spellTime = 0;
        spellCost = 0;
        spellString = "";
        spellMirror = -1;
        spellPosX[0][0] = 0;
        spellPosX[1][0] = 0;
        spellPosY[0][0] = 0;
        spellPosY[1][0] = 0;
        spellPosCount = 1;
        spellName = "";
        spellID = -1;
        scr35_UpdateVision();
        
        if (instance_exists(o35__Enemy) || instance_exists(o35_Player))
        {
            gameState = UnknownEnum.Value_1;
            inputDelayMessage = "";
        }
        else if (gameState != UnknownEnum.Value_8)
        {
            gameState = UnknownEnum.Value_0;
        }
    }
    else if (spellPosCount != _spellPosCountPrev)
    {
        if (spellID != -1)
        {
            with (o35_Game)
                scrSfx(soundSpellCastOK, 30);
        }
        else
        {
            with (o35_Game)
                scrSfx(soundSpellCastNav, 30);
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_8 = 8
}
