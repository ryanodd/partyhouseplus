function scr35_TurnTick()
{
    turnCount++;
    spawnCount--;
    turnTickCount = max(10, turnTickCount + 10);
    
    if (turnTickCount > 10)
        turnTickCount = 10 + (turnTickCount % 10);
    
    if ((turnCount % 3) == 0)
        mp = min(mp + 1, mpMax);
    
    if ((turnCount % 500) == 0)
    {
        with (o35_iCrone)
            event_user(1);
    }
    
    if ((turnCount % 2) == 0)
        bugLife = min(bugLife + 1, 64);
    
    if ((turnCount % 2) == 0)
    {
        for (var _xx = 0; _xx < (mapSize - 1); _xx++)
        {
            for (var _yy = 0; _yy < (mapSize - 1); _yy++)
            {
                if (map[_xx][_yy] == "^")
                    map[_xx][_yy] = "_";
                else if (map[_xx][_yy] == "_")
                    map[_xx][_yy] = "^";
            }
        }
    }
    
    var _inboat = false;
    
    with (o35_iLavaBoat)
    {
        if (ox == other.pX && oy == other.pY)
            _inboat = true;
    }
    
    if (map[pX][pY] == ">")
    {
        muteBGM();
        stateBGM = 0;
        scrSfx(soundDescend, 80);
        descending = 60;
    }
    else if (map[pX][pY] == "^" && isFlying == 0)
    {
        if (gameState == UnknownEnum.Value_0)
            scrSfx(soundPlayerDamage, 50);
        
        hp = max(hp - 10, 0);
        
        with (o35_Background)
            y = 8;
    }
    else if (map[pX][pY] == "5" && isFlying == 0)
    {
        if (gameState == UnknownEnum.Value_0)
            scrSfx(soundPlayerFall, 50);
        
        hp = 0;
        descending = 60;
    }
    else if (map[pX][pY] == "6" && isFlying == 0 && !_inboat)
    {
        if (gameState == UnknownEnum.Value_0 && !audio_is_playing(soundPoison))
            scrSfx(soundPoison, 50);
        
        isPoisoned = min(isPoisoned + 5, 30);
    }
    else if (map[pX][pY] == "9" && isFlying == 0 && !_inboat)
    {
        if (gameState == UnknownEnum.Value_0 && !audio_is_playing(soundBurn))
            scrSfx(soundBurn, 50);
        
        isBurning = min(isBurning + 5, 15);
    }
    
    var _foeMove = true;
    
    if (isShielded > 0)
    {
        isShielded = max(0, isShielded - 1);
        
        if (isShielded == 0)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_shield_end");
    }
    
    if (isHasted > 0)
    {
        isHasted = max(0, isHasted - 1);
        
        if ((isHasted % 2) == 0)
            _foeMove = false;
        
        if (isHasted == 0)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_haste_end");
    }
    
    if (isPoisoned > 0)
    {
        isPoisoned = max(0, isPoisoned - 1);
        hp = max(hp - 3, 1);
        stam = max(stam - 2, 0);
        
        if (isPoisoned == 0)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_poison_end");
    }
    
    if (isBurning > 0)
    {
        isBurning = max(0, isBurning - 1);
        hp -= 2;
        
        if (isBurning == 0)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_burning_end");
    }
    
    if (isStone > 0)
    {
        isStone = min(isStone + 1, 100);
        
        if (isStone == 100)
        {
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_petrify_full");
            hp = 0;
        }
    }
    
    if (isSlowed > 0)
    {
        isSlowed = max(0, isSlowed - 1);
        
        if (isSlowed == 0)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_slow_end");
    }
    
    if (isFlying > 0)
    {
        isFlying = max(0, isFlying - 1);
        
        if (isFlying == 0)
        {
            if (map[pX][pY] == "^")
            {
                if (gameState == UnknownEnum.Value_0)
                    scrSfx(soundPlayerDamage, 50);
                
                hp = max(hp - 10, 0);
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_flight_end_spikes");
            }
            else if (map[pX][pY] == "5")
            {
                if (gameState == UnknownEnum.Value_0)
                    scrSfx(soundPlayerFall, 50);
                
                hp = 0;
                descending = 60;
            }
            else
            {
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_flight_end_safe");
            }
        }
    }
    
    if (isPowerful > 0)
    {
        isPowerful = max(0, isPowerful - 1);
        
        if (isPowerful == 0)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_power_end");
    }
    
    if (isInvisible > 0)
    {
        isInvisible = max(0, isInvisible - 1);
        
        if (isInvisible == 0)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_invis_end");
    }
    
    if (isSlimed > 0)
    {
        isSlimed = max(0, isSlimed - 1);
        
        if (isSlimed == 0)
            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_slime_end");
    }
    
    with (o35_iIceBlock)
        duration--;
    
    with (o35_iBoulder)
    {
        if (alarm[0] == -1)
        {
            if (rollDir != -1)
            {
                event_user(2);
                
                if (ox == other.pX && oy == other.pY)
                {
                    if (o35_Game.gameState == UnknownEnum.Value_0)
                        scrSfx(o35_Game.soundEnvBoulderCrash, 70);
                    
                    instance_destroy();
                    instance_create(room_width * 0.5, room_height * 0.5, o35_iBoulderFall);
                    scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "env_boulder_hit_roll");
                }
                else if ((abs(ox - other.pX) + abs(oy - other.pY)) < 4)
                {
                    if (o35_Game.gameState == UnknownEnum.Value_0)
                        scrSfx(o35_Game.soundEnvBoulderRoll, 15);
                }
            }
        }
    }
    
    with (o35_iWhirlwind)
    {
        if (alarm[0] == -1)
            event_perform(ev_alarm, 0);
    }
    
    if (gameState != UnknownEnum.Value_1 && hp > 0)
    {
        with (o35__EnemyMap)
        {
            if (doDestroy)
                mobAge++;
            
            if (_foeMove)
            {
                if ((mx != o35_Game.pX || my != o35_Game.pY) && mobMove > 0)
                {
                    if ((o35_Game.isInvisible == 0 || mobMove == 4) && isFrozen == 0 && mapStunned == 0)
                        scr35_MobMove(mobMove);
                    else if (mapStunned > 0)
                        mapStunned -= 1;
                }
                else
                {
                    mapStunned -= 1;
                }
            }
            
            if (mx == o35_Game.pX && my == o35_Game.pY)
            {
                if (!o35_Game.isInvisible)
                {
                    if (mobType == 5)
                    {
                        if (o35_Game.currentFloor == 2 && floor(scrIRandom(o35_Game.torchCount * 0.5)) < instance_number(o35_iTorch))
                            itemDrop = -1;
                        
                        if (o35_Game.currentFloor == 2 && instance_number(o35_iTorch) == o35_Game.torchCount)
                        {
                            damageTaken = 110;
                            scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "phantom_weakened");
                        }
                        
                        if (o35_Game.currentFloor == 4 && instance_number(o35_iTorch) == o35_Game.torchCount)
                            itemDrop = UnknownEnum.Value_18;
                    }
                    
                    scr35_StartCombat(mobCreatures, 0);
                    
                    if (!essenceDrop)
                        essenceGained = 0;
                    
                    o35_Game.fightReward = itemDrop;
                    mobType = 0;
                    mobMove = 0;
                    doDestroy = true;
                    break;
                }
                else
                {
                    scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "status_invis_nofight");
                }
            }
        }
        
        if (gameState != UnknownEnum.Value_1 && o35_Game.spawnCount <= 0 && (o35_Game.currentFloor > 0 || o35_Game.turnCount < 150))
        {
            scr35_MobSpawn();
            o35_Game.spawnCount = scrIRandomRange(2, 25);
        }
    }
    
    if (gameState == UnknownEnum.Value_1)
    {
        with (o35__EnemyMap)
        {
            if (doDestroy && ((mobType == 0 && abs(mx - o35_Game.pX) <= 6 && abs(my - o35_Game.pY) <= 6) || (mobType == 1 && abs(mx - o35_Game.pX) <= 3 && abs(my - o35_Game.pY) <= 3) || ((mx == o35_Game.pX || my == o35_Game.pY) && point_direction(o35_Game.pX, o35_Game.pY, mx, my) == o35_Game.pDir) || mobAge > 16))
            {
                instance_destroy();
                o35_Game.mapEnemies -= 1;
            }
        }
    }
    
    if (gameState == UnknownEnum.Value_0 && !instance_exists(oTextBox) && (pX != oX || pY != oY) && (scr35_PlayerHasItem(UnknownEnum.Value_51) || scr35_PlayerHasItem(UnknownEnum.Value_52) || scr35_PlayerHasItem(UnknownEnum.Value_53)) && (!scr35_PlayerHasItem(UnknownEnum.Value_53) || eggHatchTime > 30))
    {
        eggHatchTime++;
        
        if (eggHatchTime > 200 || scr35_PlayerHasItem(UnknownEnum.Value_53))
        {
            if (scr35_PlayerHasItem(UnknownEnum.Value_53, -1, 1))
            {
                scrSfx(soundEncounter, 80);
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_combat_bug_betray");
                gameState = UnknownEnum.Value_1;
                var _playerObj = instance_create(camera_get_view_x(view_get_camera(0)) + 193, camera_get_view_y(view_get_camera(0)) + 216 + 48, o35_Player);
                _playerObj.state = UnknownEnum.Value_m1;
                _playerObj.moveCount = 48;
                var _enemyObj = instance_create(camera_get_view_x(view_get_camera(0)) + 112 + 80, (camera_get_view_y(view_get_camera(0)) + 216) - 64, o35_eFormidKnight);
                _enemyObj.state = UnknownEnum.Value_m1;
                _enemyObj.inForeground = true;
                _enemyObj.depth = 10;
            }
            else if (scr35_PlayerHasItem(UnknownEnum.Value_52, -1, 1))
            {
                scr35_PlayerHasItem(UnknownEnum.Value_53, 1, 1);
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_insect_larva_grow");
            }
            else if (scr35_PlayerHasItem(UnknownEnum.Value_51, -1, 1))
            {
                scr35_PlayerHasItem(UnknownEnum.Value_52, 1, 1);
                scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_insect_egg_hatch");
            }
            
            eggHatchTime = 0;
        }
    }
}

enum UnknownEnum
{
    Value_m1 = -1,
    Value_0,
    Value_1,
    Value_18 = 18,
    Value_51 = 51,
    Value_52,
    Value_53
}
