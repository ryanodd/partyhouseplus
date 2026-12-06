function scr35_ModeExplore()
{
    if (inputDelay > 0)
    {
        inputDelay--;
        exit;
    }
    
    if (stateBGM == 0)
    {
        var _biome = max(0, floor((currentFloor - 1) / 2));
        scrBGM(stageBGM[_biome]);
        stateBGM = 1;
    }
    
    scrGetInput(0);
    oX = pX;
    oY = pY;
    turned = false;
    
    if (fire1)
    {
        spellPosCount = 1;
        spellTime = -5;
        
        if (!outOfMenu && (pressUp || pressDown || pressLeft || pressRight))
        {
            gameState = UnknownEnum.Value_2;
            scr35_ModeSpell();
        }
    }
    else
    {
        outOfMenu = false;
    }
    
    if (!fire2)
        waitCount = 0;
    
    if (pressUp && !fire1)
    {
        pX += lengthdir_x(1, pDir);
        pY += lengthdir_y(1, pDir);
        moved = true;
    }
    else if (pressDown && !fire1)
    {
        pX -= lengthdir_x(1, pDir);
        pY -= lengthdir_y(1, pDir);
        moved = true;
    }
    else if (pressLeft && !fire1)
    {
        pDir += 90;
        pDir = scrWrap(pDir, 360);
        turned = true;
    }
    else if (pressRight && !fire1)
    {
        pDir -= 90;
        pDir = scrWrap(pDir, 360);
        turned = true;
    }
    else if (fire2pressed)
    {
        event_user(2);
        textBoxLerp = 0;
    }
    
    if (map[pX][pY] == "8")
    {
        with (o35_Game)
        {
            if (gameState == UnknownEnum.Value_0)
                scrSfx(soundPlayerStep[scrIRandomRange(0, 2)], 10);
        }
        
        var _dir = point_direction(oX, oY, pX, pY);
        pX += lengthdir_x(1, _dir);
        pY += lengthdir_y(1, _dir);
        moved = true;
        oX = pX;
        oY = pY;
    }
    
    var _inSolid = false;
    var _turnStop = true;
    
    if (map[pX][pY] == "1" || map[pX][pY] == "4" || map[pX][pY] == "w" || map[pX][pY] == "t" || map[pX][pY] == "T" || map[pX][pY] == "?" || map[pX][pY] == "7" || map[pX][pY] == "%" || map[pX][pY] == ":" || (map[pX][pY] == "5" && isFlying == 0) || (ord(map[pX][pY]) >= 65 && ord(map[pX][pY]) < 73))
    {
        _inSolid = true;
        trace(map[pX][pY]);
        trace(moved);
    }
    
    with (o35__Interactable)
    {
        if (ox == other.pX && oy == other.pY && isWall)
        {
            if (object_index == o35_iSetpiece)
            {
                event_user(1);
            }
            else
            {
                _inSolid = true;
                other.moved = false;
                event_user(1);
                
                if (other.moved)
                    _turnStop = false;
            }
        }
    }
    
    if (_inSolid && (pX != oX || pY != oY))
    {
        scrSfx(soundWallBonk, 50, false, false);
        pX = oX;
        pY = oY;
        o35_Background.y += 6;
        o35_WallBack.y += 6;
        o35_WallFront.y += 6;
        o35_WallL.y += 6;
        o35_WallR.y += 6;
        
        if (_turnStop)
            moved = false;
    }
    else if (map[pX][pY] == "9")
    {
        with (o35_iLavaBoat)
        {
            if (ox == other.oX && oy == other.oY)
            {
                ox = other.pX;
                oy = other.pY;
            }
        }
    }
    
    if (moved || turned)
    {
        with (oFxDummy)
            instance_destroy();
        
        memory[pX][pY] = 0;
        memory[pX + lengthdir_x(1, pDir)][pY + lengthdir_y(1, pDir)] = 0;
        memory[pX + lengthdir_x(1, pDir + 90)][pY + lengthdir_y(1, pDir + 90)] = 0;
        memory[pX + lengthdir_x(1, pDir - 90)][pY + lengthdir_y(1, pDir - 90)] = 0;
        memory[pX + lengthdir_x(1, pDir) + lengthdir_x(1, pDir + 90)][pY + lengthdir_y(1, pDir) + lengthdir_y(1, pDir + 90)] = 0;
        memory[pX + lengthdir_x(1, pDir) + lengthdir_x(1, pDir - 90)][pY + lengthdir_y(1, pDir) + lengthdir_y(1, pDir - 90)] = 0;
        
        if (moved)
        {
            scr35_TurnTick();
            
            if (o35_Game.gameState == UnknownEnum.Value_0)
            {
                var _spikeFloorSoundTrig = false;
                
                if ((turnCount % 2) == 0)
                {
                    for (var i = -1; i < 2; i++)
                    {
                        for (var j = -1; j < 2; j++)
                        {
                            var _xx = clamp(pX + i, 0, mapSize - 1);
                            var _yy = clamp(pY + j, 0, mapSize - 1);
                            
                            if (map[_xx][_yy] == "^" || map[_xx][_yy] == "_")
                                _spikeFloorSoundTrig = true;
                        }
                    }
                }
                
                if (_spikeFloorSoundTrig)
                {
                    with (o35_Game)
                        scrSfx(soundEnvSpikeFloor, 10);
                }
                else if (pX != oX || pY != oY)
                {
                    if (map[pX][pY] == "9" && map[oX][oY] == "9")
                    {
                        with (o35_Game)
                            scrSfx(soundPlayerStepBoat, 10);
                    }
                    else if (!isFlying)
                    {
                        with (o35_Game)
                            scrSfx(soundPlayerStep[scrIRandomRange(0, 2)], 10);
                    }
                }
            }
        }
        
        scr35_UpdateVision();
        
        with (o35_iFireball)
            depth = 20 + (point_distance(ox, oy, o35_Game.pX, o35_Game.pY) * 10);
        
        with (o35_iWhirlwind)
            depth = 20 + (point_distance(ox, oy, o35_Game.pX, o35_Game.pY) * 10);
        
        with (o35__EnemyMap)
            depth = 23 + (point_distance(mx, my, o35_Game.pX, o35_Game.pY) * 10);
        
        with (o35__Interactable)
            depth = 25 + (point_distance(ox, oy, o35_Game.pX, o35_Game.pY) * 10);
        
        with (o35_iIceBlock)
            depth = 30 + (point_distance(ox, oy, o35_Game.pX, o35_Game.pY) * 10);
        
        moved = false;
        turned = false;
    }
    
    if (hp <= 0 && descending == 0)
    {
        if (gameState != UnknownEnum.Value_m99 && !instance_exists(oTextBox))
        {
            if (isBurning)
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "death_burning");
            else
                scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "death_combat");
        }
        
        gameState = UnknownEnum.Value_m99;
    }
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_0 = 0,
    Value_2 = 2
}
