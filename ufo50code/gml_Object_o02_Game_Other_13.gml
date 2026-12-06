SUB_INIT = 0;
SUB_READY = 1;
SUB_GENERATE = 2;
SUB_CONTROL_START = 3;
SUB_CONTROL = 4;
SUB_CONTROL_END = 5;
SUB_ASSASSIN_START = 6;
SUB_ASSASSIN = 7;
SUB_EXTRA_ASSASSIN_START = 8;
SUB_EXTRA_ASSASSIN = 9;
SUB_DEATH_CHECK = 10;
SUB_MOVE_START = 11;
SUB_ATTACK_START = 12;
SUB_ATTACK = 13;
SUB_EXTRA_ATTACK_START = 14;
SUB_EXTRA_ATTACK = 15;
SUB_DEATH_CHECK_2 = 16;
SUB_ATTACK_CASTLE = 17;
SUB_MOVE = 18;
SUB_DEATH_CHECK_3 = 19;
SUB_VICTORY_CHECK = 20;
SUB_EXTRA_MOVE_START = 21;
SUB_ATTACK_CASTLE_2 = 22;
SUB_EXTRA_MOVE = 23;
SUB_VICTORY_CHECK_2 = 24;
SUB_TURN_END = 25;

if (substate == SUB_INIT)
{
    scrSfx(soundMatchStart, 80);
    stateBGM = 0;
    timer = 80;
    scrSwitchSub(SUB_READY);
}
else if (substate == SUB_READY)
{
    for (var p = 1; p <= players; p++)
    {
        selSprite[p] = s02_SelectorOff;
        selImage[p] = 1;
    }
    
    timer--;
    
    if (timer == 0)
    {
        for (var p = 1; p <= players; p++)
        {
            selSprite[p] = s02_SelectorOff;
            selImage[p] = 0;
        }
        
        scrSwitchSub(SUB_MOVE);
    }
}
else if (substate == SUB_GENERATE)
{
    if (stateBGM == 0)
    {
        mute(soundMatchStart);
        scrBGM(bgm02_gameplay);
        stateBGM = 1;
    }
    
    scrSfx(soundUnitGenerate, 10);
    var roll = 0;
    var unitType = 0;
    var redRow = scrIRandom(5);
    var attempts = 0;
    
    while (scr02_GetUnit(LEFT_EDGE + 16, TOP_EDGE + (32 * redRow) + 16, o02___Unit) && attempts <= 5)
    {
        redRow += 1;
        attempts += 1;
        
        if (redRow > 5)
            redRow = 0;
    }
    
    if (attempts <= 5)
    {
        if (bagRandom)
        {
            unitType = ds_list_find_value(unitPool[RED], bagIndex[RED]);
            bagIndex[RED]++;
            
            if (bagIndex[RED] == ds_list_size(unitPool[RED]))
            {
                bagIndex[RED] = 0;
                scrShuffle(unitPool[RED]);
            }
        }
        else
        {
            roll = scrIRandomRange(0, ds_list_size(unitPool[RED]) - 1);
            unitType = ds_list_find_value(unitPool[RED], roll);
        }
        
        if (hasHero && heroCounter[RED] >= heroCost[RED])
        {
            scrSfx(soundHeroAppears, 75);
            heroCounter[RED] -= heroCost[RED];
            unitType = RED_HERO;
            heroAnnouncementTimer = 160;
        }
        
        scr02_CreateUnit(unitType, LEFT_EDGE, TOP_EDGE + (32 * redRow));
    }
    
    var numBlueUnits = 1;
    genFloat += (genPercent / 100);
    
    while (floor(genFloat) > genInt)
    {
        genInt++;
        numBlueUnits++;
    }
    
    for (var u = 1; u <= numBlueUnits; u++)
    {
        var blueRow;
        
        if (u == 1)
            blueRow = 5 - redRow;
        else if (u == 2)
            blueRow = scrIRandom(5);
        
        attempts = 0;
        
        while (scr02_GetUnit(RIGHT_EDGE + 16, TOP_EDGE + (32 * blueRow) + 16, o02___Unit) && attempts <= 5)
        {
            attempts += 1;
            blueRow += 1;
            
            if (blueRow > 5)
                blueRow = 0;
        }
        
        if (attempts <= 5)
        {
            if (bagRandom)
            {
                unitType = ds_list_find_value(unitPool[BLUE], bagIndex[BLUE]);
                bagIndex[BLUE]++;
                
                if (bagIndex[BLUE] == ds_list_size(unitPool[BLUE]))
                {
                    bagIndex[BLUE] = 0;
                    scrShuffle(unitPool[BLUE]);
                }
            }
            else
            {
                if (!mirrorMatch || u == 2)
                    roll = scrIRandomRange(0, ds_list_size(unitPool[BLUE]) - 1);
                
                unitType = ds_list_find_value(unitPool[BLUE], roll);
            }
            
            if (hasHero && players == 2 && heroCounter[BLUE] >= heroCost[BLUE])
            {
                scrSfx(soundHeroAppears, 75);
                heroCounter[BLUE] -= heroCost[BLUE];
                unitType = BLUE_HERO;
                heroAnnouncementTimer = 160;
            }
            
            scr02_CreateUnit(unitType, RIGHT_EDGE, TOP_EDGE + (32 * blueRow));
        }
    }
    
    for (var j = RED; j <= BLUE; j++)
    {
        var createX;
        
        if (j == RED)
            createX = LEFT_EDGE;
        else if (j == BLUE)
            createX = RIGHT_EDGE;
        
        for (var i = 0; i < ds_list_size(promotedUnits[j]); i++)
        {
            var row = scrIRandom(5);
            attempts = 0;
            
            while (scr02_GetUnit(createX + 16, TOP_EDGE + (32 * row) + 16, o02___Unit) && attempts <= 5)
            {
                row += 1;
                attempts += 1;
                
                if (row > 5)
                    row = 0;
            }
            
            if (attempts <= 5)
                var _newUnit = scr02_CreateUnit(ds_list_find_value(promotedUnits[j], i), createX, TOP_EDGE + (32 * row));
        }
        
        ds_list_clear(promotedUnits[j]);
    }
    
    scrSwitchSub(SUB_CONTROL_START);
}
else if (substate == SUB_CONTROL_START)
{
    if (PUZZLE_MODE)
    {
        if (MOVES_PER_TURN > 0)
            movesLeft = MOVES_PER_TURN;
        else
            movesLeft = -1;
    }
    
    timer = timerMax;
    scrSwitchSub(SUB_CONTROL);
}
else if (substate == SUB_CONTROL)
{
    if (timer <= 0)
    {
        timer = 0;
        scrSwitchSub(SUB_CONTROL_END);
        exit;
    }
    
    if (PUZZLE_MODE && timer <= 24)
    {
        timer--;
        exit;
    }
    
    if (!fastForward)
    {
        if (!PUZZLE_MODE)
            timer = max(timer - 1, 0);
        else if (movesLeft == 0)
            timer = min(timer - 1, 24);
    }
    else if (!PUZZLE_MODE)
    {
        timer = max(timer - 10, 0);
    }
    else
    {
        timer = min(timer - 1, 4);
        movesLeft = 0;
    }
    
    for (var p = 1; p <= players; p++)
    {
        var i = p - 1;
        selLeft[p] = false;
        selRight[p] = false;
        selUp[p] = false;
        selDown[p] = false;
        
        if (bFire2[i] && !selGrab[p])
        {
            var selectableUnit = scr02_GetUnit(selX[p] + 16, selY[p] + 16, o02___Unit);
            
            if (verify(selectableUnit))
            {
                if (p == selectableUnit.team)
                {
                    scrSfx(soundUnitGrab, 40);
                    selGrab[p] = true;
                    selStartColumn[p] = selectableUnit.x / 32;
                    selSwapper[p] = selectableUnit;
                }
            }
        }
        
        if (selGrab[p])
        {
            if (!bFire2[i] || !verify(selSwapper[p]))
                selGrab[p] = false;
        }
        
        if (selGrab[p] && verify(selSwapper[p]))
        {
            var enemyUnit;
            
            if (p == RED)
                enemyUnit = o02__UnitBlue;
            else if (p == BLUE)
                enemyUnit = o02__UnitRed;
            
            if (selX[p] != LEFT_EDGE && (selX[p] != (selStartColumn[p] * 32) || p == RED))
            {
                var enemyLeft = scr02_GetUnit(selX[p] - 16, selY[p] + 16, enemyUnit);
                
                if (!verify(enemyLeft))
                    selLeft[p] = true;
            }
            
            if (selX[p] != RIGHT_EDGE && (selX[p] != (selStartColumn[p] * 32) || p == BLUE))
            {
                var enemyRight = scr02_GetUnit(selX[p] + 48, selY[p] + 16, enemyUnit);
                
                if (!verify(enemyRight))
                    selRight[p] = true;
            }
            
            if (selY[p] != TOP_EDGE)
            {
                var enemyUp = scr02_GetUnit(selX[p] + 16, selY[p] - 16, enemyUnit);
                
                if (!verify(enemyUp))
                    selUp[p] = true;
            }
            
            if (selY[p] != BOTTOM_EDGE)
            {
                var enemyDown = scr02_GetUnit(selX[p] + 16, selY[p] + 48, enemyUnit);
                
                if (!verify(enemyDown))
                    selDown[p] = true;
            }
            
            var swapToX = selX[p];
            var swapToY = selY[p];
            
            if (bPressUp[i] && selUp[p])
                swapToY = selY[p] - 32;
            else if (bPressDown[i] && selDown[p])
                swapToY = selY[p] + 32;
            else if (bPressLeft[i] && selLeft[p])
                swapToX = selX[p] - 32;
            else if (bPressRight[i] && selRight[p])
                swapToX = selX[p] + 32;
            
            if (swapToX != selX[p] || swapToY != selY[p])
            {
                if (PUZZLE_MODE && MOVES_PER_TURN > 0)
                    movesLeft--;
                
                var swapWithUnit = scr02_GetUnit(swapToX + 16, swapToY + 16, o02___Unit);
                selSwapper[p].swapping = true;
                selSwapper[p].swapFromX = selSwapper[p].x;
                selSwapper[p].swapFromY = selSwapper[p].y;
                selSwapper[p].x = swapToX;
                selSwapper[p].y = swapToY;
                
                if (verify(swapWithUnit))
                {
                    scrSfx(soundUnitSwap, 40);
                    swapWithUnit.swapping = true;
                    swapWithUnit.swapFromX = swapWithUnit.x;
                    swapWithUnit.swapFromY = swapWithUnit.y;
                    swapWithUnit.x = selX[p];
                    swapWithUnit.y = selY[p];
                    
                    if (selSwapper[p].type == swapWithUnit.type)
                    {
                        selSwapper[p].suppressFormationSound = true;
                        swapWithUnit.suppressFormationSound = true;
                    }
                }
                
                selSwapFromX[p] = selX[p];
                selSwapFromY[p] = selY[p];
                selX[p] = swapToX;
                selY[p] = swapToY;
                selSwapping[p] = true;
            }
        }
        
        if (selGrab[p])
        {
            selSprite[p] = s02_SelectorArrows;
            selImage[p] = 0;
        }
        else
        {
            selSprite[p] = s02_SelectorOff;
            
            if (bFire2[i])
                selImage[p] = 2;
            else
                selImage[p] = 0;
        }
    }
    
    scr02_FormationCheck();
}
else if (substate == SUB_CONTROL_END)
{
    for (var p = 1; p <= players; p++)
    {
        selGrab[p] = false;
        selSprite[p] = s02_SelectorOff;
        selImage[p] = 1;
        selRight[p] = false;
        selLeft[p] = false;
        selUp[p] = false;
        selDown[p] = false;
    }
    
    scr02_FormationCheck();
    var redSwapping = 0;
    
    with (o02__UnitRed)
        redSwapping += swapping;
    
    var blueSwapping = 0;
    
    with (o02__UnitBlue)
        blueSwapping += swapping;
    
    if (redSwapping == 0 && blueSwapping == 0)
    {
        if (EARLY_ASSASSIN_ATTACK)
            scrSwitchSub(SUB_ASSASSIN_START);
        else
            scrSwitchSub(SUB_MOVE_START);
    }
}
else if (substate == SUB_ASSASSIN_START)
{
    if ((scr02_CountUnits(RED_ASSASSINS) + scr02_CountUnits(BLUE_ASSASSINS)) == 0)
    {
        scrSwitchSub(SUB_MOVE_START);
        exit;
    }
    
    scr02_AssassinThrow(false);
    scrSwitchSub(SUB_ASSASSIN);
}
else if (substate == SUB_ASSASSIN)
{
    if (instance_number(o02_Dagger) == 0)
        scrSwitchSub(SUB_EXTRA_ASSASSIN_START);
}
else if (substate == SUB_EXTRA_ASSASSIN_START)
{
    scr02_AssassinThrow(true);
    scrSwitchSub(SUB_EXTRA_ASSASSIN);
}
else if (substate == SUB_EXTRA_ASSASSIN)
{
    if (instance_number(o02_Dagger) == 0)
        scrSwitchSub(SUB_DEATH_CHECK);
}
else if (substate == SUB_DEATH_CHECK)
{
    if (scr02_DeathCheck())
        scrSwitchSub(SUB_MOVE_START);
}
else if (substate == SUB_MOVE_START)
{
    with (o02___Unit)
    {
        if (!dead)
        {
            moving = true;
            moveDirection = FORWARD;
        }
    }
    
    scrSwitchSub(SUB_ATTACK_START);
}
else if (substate == SUB_ATTACK_START)
{
    scr02_ArchersShoot(false);
    scr02_SpearmenStab(false);
    
    if (!EARLY_ASSASSIN_ATTACK)
        scr02_AssassinThrow(false);
    
    scr02_MeleeAttack(false);
    scr02_StopBlockedUnits();
    scrSwitchSub(SUB_ATTACK);
}
else if (substate == SUB_ATTACK)
{
    with (o02___Unit)
    {
        if (hasSpear && stabbing && image_index >= 2 && verify(extraEnemy))
        {
            scr02_DoDamage(extraEnemy, true);
            extraEnemy = -4;
        }
    }
    
    var _attacksDone = true;
    
    with (o02_Arrow)
    {
        if (!stuck)
            _attacksDone = false;
    }
    
    with (o02___Unit)
    {
        if (hasSpear && stabbing)
            _attacksDone = false;
    }
    
    if (!EARLY_ASSASSIN_ATTACK && instance_number(o02_Dagger) > 0)
        _attacksDone = false;
    
    with (oFxDummy)
        _attacksDone = false;
    
    if (_attacksDone)
        scrSwitchSub(SUB_EXTRA_ATTACK_START);
}
else if (substate == SUB_EXTRA_ATTACK_START)
{
    scr02_ArchersShoot(true);
    scr02_SpearmenStab(true);
    
    if (!EARLY_ASSASSIN_ATTACK)
        scr02_AssassinThrow(true);
    
    scr02_MeleeAttack(true);
    scrSwitchSub(SUB_EXTRA_ATTACK);
}
else if (substate == SUB_EXTRA_ATTACK)
{
    with (o02___Unit)
    {
        if (hasSpear && stabbing && image_index >= 2 && verify(extraEnemy))
        {
            scr02_DoDamage(extraEnemy, true);
            extraEnemy = -4;
        }
    }
    
    var _attacksDone = true;
    
    with (o02_Arrow)
    {
        if (!stuck)
            _attacksDone = false;
    }
    
    with (o02___Unit)
    {
        if (hasSpear && stabbing)
            _attacksDone = false;
    }
    
    if (!EARLY_ASSASSIN_ATTACK && instance_number(o02_Dagger) > 0)
        _attacksDone = false;
    
    with (oFxDummy)
        _attacksDone = false;
    
    if (_attacksDone)
        scrSwitchSub(SUB_DEATH_CHECK_2);
}
else if (substate == SUB_DEATH_CHECK_2)
{
    if (scr02_DeathCheck())
        scrSwitchSub(SUB_ATTACK_CASTLE);
}
else if (substate == SUB_ATTACK_CASTLE)
{
    with (o02___Unit)
    {
        if (!dead && moving)
        {
            if (x == RIGHT_EDGE && team == RED)
                scr02_AttackCastle(BLUE);
            
            if (x == LEFT_EDGE && team == BLUE)
                scr02_AttackCastle(RED);
        }
    }
    
    scrSwitchSub(SUB_MOVE);
}
else if (substate == SUB_MOVE)
{
    scr02_MoveExecute(false);
    
    if (stateCounter == 32)
    {
        with (o02___Unit)
            moving = false;
        
        scr02_FormationCheck();
        scrSwitchSub(SUB_DEATH_CHECK_3);
    }
}
else if (substate == SUB_DEATH_CHECK_3)
{
    if (scr02_DeathCheck())
        scrSwitchSub(SUB_VICTORY_CHECK);
}
else if (substate == SUB_VICTORY_CHECK)
{
    if (castleBlueHP <= 0 && castleRedHP > 0)
        winner = RED;
    else if (castleRedHP <= 0 && castleBlueHP > 0)
        winner = BLUE;
    else if (castleBlueHP <= 0 && castleRedHP <= 0)
        winner = DRAW;
    
    if (winner)
    {
        muteBGM();
        scrSwitchState(STATE_MATCH_OVER);
        exit;
    }
    
    scrSwitchSub(SUB_EXTRA_MOVE_START);
}
else if (substate == SUB_EXTRA_MOVE_START)
{
    with (o02___Unit)
    {
        if (doubleMove && !dead)
        {
            moving = true;
            moveDirection = FORWARD;
        }
    }
    
    scr02_StopBlockedUnits();
    var _doubleMovesToMake = false;
    
    with (o02___Unit)
    {
        if (moving)
            _doubleMovesToMake = true;
    }
    
    if (!_doubleMovesToMake)
        scrSwitchSub(SUB_TURN_END);
    else
        scrSwitchSub(SUB_ATTACK_CASTLE_2);
}
else if (substate == SUB_ATTACK_CASTLE_2)
{
    with (o02___Unit)
    {
        if (!dead && moving)
        {
            if (x == RIGHT_EDGE && team == RED)
                scr02_AttackCastle(BLUE);
            
            if (x == LEFT_EDGE && team == BLUE)
                scr02_AttackCastle(RED);
        }
    }
    
    scrSwitchSub(SUB_EXTRA_MOVE);
}
else if (substate == SUB_EXTRA_MOVE)
{
    scr02_MoveExecute(true);
    
    if (stateCounter == 32)
    {
        with (o02___Unit)
            moving = false;
        
        scr02_FormationCheck();
        scrSwitchSub(SUB_VICTORY_CHECK_2);
    }
}
else if (substate == SUB_VICTORY_CHECK_2)
{
    if (castleBlueHP <= 0 && castleRedHP > 0)
        winner = RED;
    else if (castleRedHP <= 0 && castleBlueHP > 0)
        winner = BLUE;
    else if (castleBlueHP <= 0 && castleRedHP <= 0)
        winner = DRAW;
    
    if (winner)
    {
        muteBGM();
        scrSwitchState(STATE_MATCH_OVER);
        exit;
    }
    
    scrSwitchSub(SUB_TURN_END);
}
else if (substate == SUB_TURN_END)
{
    turnCounter++;
    
    if (players == 2)
    {
        if (turnCounter >= TURNS_TIL_SPEED_UP)
            timerMax = TIMER_LENGTH_FASTER;
        
        if (turnCounter >= TURNS_TIL_SECOND_SPEED_UP)
            timerMax = TIMER_LENGTH_EVEN_FASTER;
    }
    
    if (mode == MODE_ENDLESS)
    {
        points += (1 * pointMultiplier);
        pointsDelta += (1 * pointMultiplier);
        
        if (turnCounter == ENDLESS_TIER1 || turnCounter == ENDLESS_TIER2 || turnCounter == ENDLESS_TIER3 || turnCounter == ENDLESS_TIER4)
        {
            for (var i = 0; i < 12; i++)
            {
                for (var j = 0; j < 7; j++)
                {
                    var getTile = tile_layer_find(1000000, 32 * i, 32 * j);
                    tile_set_region(getTile, tile_get_left(getTile) + 192, tile_get_top(getTile), 32, 32);
                }
            }
        }
        
        genPercent += 1;
    }
    
    with (o02___Unit)
        oldHP = hp;
    
    with (o02___Unit)
        hitBy = array_create(0);
    
    scrSwitchSub(SUB_GENERATE);
}
