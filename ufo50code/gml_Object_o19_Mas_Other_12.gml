scrGetInput(0);

for (var i = 0; i < 3; i++)
{
    if (tDamageFeedback[i] > 0)
        tDamageFeedback[i]--;
    else if (lifePre[i] > global.g19_life[i])
        lifePre[i] = max(lifePre[i] * 0.95, global.g19_life[i]);
}

for (var i = 0; i < eCount; i++)
{
    if (eFloat[i])
    {
        eSine[i] = scrWrap(eSine[i] - 2, 360);
        eYSine[i] += dsin(eSine[i]) * 0.05;
    }
}

if (battleState == 90)
{
    tTrans++;
    
    if (tTrans == 50)
    {
        scrSfx(soundBattleTransition, 80);
        tTrans = 0;
        battleState++;
    }
}
else if (battleState == 91)
{
    tTrans += 2;
    
    if (tTrans == 12)
        battleState++;
}
else if (battleState == 92)
{
    tTrans -= 2;
    
    if (tTrans == 0)
    {
        if (bossBattle)
            scrBGM(bgm19_boss);
        else if (bgmMode == 0)
            scrBGM(bgm19_battle);
        
        battleState = 0;
    }
}
else if (battleState == 0)
{
    var nextPhase = false;
    
    if (t++ >= 8)
        t = 0;
    
    if (subMenu == 0)
    {
        var menuSelPrev = menuSel;
        menuSel = scr19_MenuInput(pressUp, pressDown, menuSel, 0, 3, true);
        
        if (menuSel != menuSelPrev)
            scrSfx(soundBattleNavi, 10);
        
        if (fire2pressed)
        {
            if (menuSel == 0 || menuSel == 1)
            {
                currHand[lizCurr] = (lizCurr * 2) + menuSel;
                currItem = global.g19_invEquip[currHand[lizCurr]];
                
                if (currItem != -1 && global.g19_invUses[currHand[lizCurr]] > 0)
                {
                    scrSfx(soundItemSet, 15);
                    currItemType = ds_grid_get(global.g19_dsItem, global.g19_invEquip[currHand[lizCurr]], 1);
                    
                    if (currItemType == 0 || currItemType == 1 || currItemType == 2)
                    {
                        optionCount = 2;
                        optionMenu1[0] = ACTION_ATTACK;
                        optionMenu1[1] = ACTION_DEFEND;
                        
                        if (currItem == 9)
                            optionMenu1[1] = ACTION_HEAL;
                    }
                    else if (currItemType == 3)
                    {
                        if (currItem == 65)
                        {
                            optionCount = 1;
                            optionMenu1[0] = ACTION_REVIVE;
                        }
                        else
                        {
                            optionCount = 1;
                            optionMenu1[0] = ACTION_HEAL;
                        }
                    }
                    else if (currItemType == 4)
                    {
                        if (currItem == 80)
                        {
                            optionCount = 1;
                            optionMenu1[0] = ACTION_ATTACK;
                        }
                        else if (currItem == 81)
                        {
                            optionCount = 1;
                            optionMenu1[0] = ACTION_ESCAPE;
                        }
                    }
                    
                    menuSel2 = 0;
                    menuSel3 = lizCurr;
                    
                    if (optionMenu1[0] == ACTION_ATTACK)
                    {
                        menuSel3 = 0;
                        
                        while (!eAlive[menuSel3])
                            menuSel3++;
                    }
                    
                    if (optionMenu1[0] == ACTION_HEAL || optionMenu1[0] == ACTION_DEFEND || optionMenu1[0] == ACTION_REVIVE)
                        drawEnemies = false;
                    
                    subMenu = 1;
                }
                else
                {
                    scrSfx(soundNope, 15);
                }
            }
            else if (menuSel == 2)
            {
                scrSfx(soundBattleSelect, 15);
                lizAction[lizCurr][0] = ACTION_PASS;
                menuSel = 0;
                nextPhase = false;
                lizCurr++;
                
                if (lizCurr > 2)
                {
                    nextPhase = true;
                }
                else
                {
                    while (!global.g19_alive[lizCurr])
                    {
                        lizCurr++;
                        
                        if (lizCurr > 2)
                        {
                            nextPhase = true;
                            break;
                        }
                    }
                }
            }
            else if (menuSel == 3)
            {
                scrSfx(soundBattleSelect, 15);
                
                if (!canEscape)
                {
                    textBox[0] = scrString("cant_escape");
                    battleStep = 55;
                }
                else if (scrIRandomRange(0, 3) == 0)
                {
                    textBox[0] = scrString("you_escape");
                    battleStep = 50;
                }
                else
                {
                    textBox[0] = scrString("failed_escape");
                    battleStep = 55;
                }
                
                scrInputClear();
                battleState = 1;
            }
        }
        else if (fire1pressed)
        {
            if (lizCurr > 0)
            {
                scrSfx(soundDeselect, 10);
                
                if ((lizCurr == 1 && global.g19_alive[0]) || (lizCurr == 2 && global.g19_alive[1]))
                {
                    menuSel = 0;
                    lizCurr--;
                }
                else if (lizCurr == 2 && global.g19_alive[0])
                {
                    menuSel = 0;
                    lizCurr = 0;
                }
            }
        }
    }
    else if (subMenu == 1)
    {
        var menuSel2prev = menuSel2;
        menuSel2 = scr19_MenuInput(pressUp, pressDown, menuSel2, 0, optionCount - 1, 1);
        
        if (menuSel2prev != menuSel2)
        {
            scrSfx(soundTargetBank, 10);
            menuSel3 = lizCurr;
            
            if (optionMenu1[menuSel2] == ACTION_ATTACK)
            {
                menuSel3 = 0;
                
                while (!eAlive[menuSel3])
                    menuSel3++;
                
                drawEnemies = true;
            }
            
            if (optionMenu1[menuSel2] == ACTION_HEAL || optionMenu1[menuSel2] == ACTION_DEFEND || optionMenu1[menuSel2] == ACTION_REVIVE)
                drawEnemies = false;
        }
        
        if (optionMenu1[menuSel2] == ACTION_ATTACK)
        {
            var menuSelPrev = menuSel3;
            menuSel3 = scr19_MenuInput(pressLeft, pressRight, menuSel3, 0, eCount - 1, 1);
            
            while (!eAlive[menuSel3])
                menuSel3 = scr19_MenuInput(pressLeft, pressRight, menuSel3, 0, eCount - 1, 1);
            
            if (menuSel3 != menuSelPrev)
                scrSfx(soundTargetNavi, 10);
        }
        else if (optionMenu1[menuSel2] == ACTION_HEAL || optionMenu1[menuSel2] == ACTION_DEFEND || optionMenu1[menuSel2] == ACTION_REVIVE)
        {
            var menuSelPrev = menuSel3;
            menuSel3 = scr19_MenuInput(pressLeft, pressRight, menuSel3, 0, 2, 1);
            
            if (menuSel3 != menuSelPrev)
                scrSfx(soundTargetNavi, 10);
        }
        
        if (fire2pressed)
        {
            scrSfx(soundBattleSelect, 15);
            drawEnemies = true;
            
            if (optionMenu1[menuSel2] == ACTION_ESCAPE)
            {
                if (!canEscape)
                {
                    textBox[0] = scrString("cant_escape");
                    battleStep = 55;
                }
                else
                {
                    textBox[0] = scrString("you_escape");
                    battleStep = 50;
                }
                
                global.g19_invUses[currHand[lizCurr]]--;
                scrInputClear();
                battleState = 1;
            }
            else
            {
                lizAction[lizCurr][0] = optionMenu1[menuSel2];
                lizAction[lizCurr][1] = menuSel;
                lizAction[lizCurr][2] = menuSel3;
                menuSel = 0;
                subMenu = 0;
                lizCurr++;
                
                if (lizCurr > 2)
                {
                    nextPhase = true;
                }
                else
                {
                    while (!global.g19_alive[lizCurr])
                    {
                        lizCurr++;
                        
                        if (lizCurr > 2)
                        {
                            nextPhase = true;
                            break;
                        }
                    }
                }
            }
        }
        else if (fire1pressed)
        {
            drawEnemies = true;
            subMenu = 0;
        }
    }
    
    if (nextPhase)
    {
        lizCurr = 0;
        
        while (!global.g19_alive[lizCurr])
            lizCurr++;
        
        scrInputClear();
        battleStep = 0;
        battleState = 1;
    }
}

if (battleState == 1)
{
    if (battleStep == 0)
    {
        currAction = lizAction[lizCurr][0];
        
        if (currAction != ACTION_PASS)
        {
            currItem = global.g19_invEquip[(lizCurr * 2) + lizAction[lizCurr][1]];
            currTarget = lizAction[lizCurr][2];
        }
        
        if (currAction == ACTION_ATTACK)
        {
            var str = sqr(lizLevel[lizCurr]) * 2;
            var wpnDmg = ds_grid_get(global.g19_dsItem, currItem, 3);
            elmAtk = ds_grid_get(global.g19_dsItem, currItem, 2);
            
            if (currItem >= 40 && currItem < 60)
                wpnDmg *= 0.6;
            
            lizLeech = false;
            
            if (currItem == 26)
                lizLeech = true;
            
            damageDeal = scr19_BattleDmg(wpnDmg, str, elmAtk, eDef[currTarget], eElm[currTarget]);
            textBox[0] = scrStringVal("x_attacks_y", global.g19_lizName[lizCurr], eName[currTarget]);
            battleStep = 10;
            var defendingEnemy = eDefender[currTarget];
            
            if (defendingEnemy != -1 && defendingEnemy != currTarget)
            {
                if (eAlive[defendingEnemy])
                {
                    eDefendee = currTarget;
                    eDefender[currTarget] = -1;
                    currTarget = defendingEnemy;
                    damageDeal = scr19_BattleDmg(wpnDmg, str, elmAtk, eDef[currTarget], eElm[currTarget]);
                    battleStep = 20;
                }
            }
        }
        else if (currAction == ACTION_DEFEND)
        {
            global.g19_invUses[currHand[lizCurr]]--;
            
            if (currItem >= 20 && currItem < 60)
                coreDef[lizCurr] += ds_grid_get(global.g19_dsItem, currItem, 3);
            else
                coreDef[lizCurr] += ds_grid_get(global.g19_dsItem, currItem, 3) * 0.5;
            
            elmDef[lizCurr][lizAction[lizCurr][1]] = ds_grid_get(global.g19_dsItem, currItem, 2);
            lizDefender[currTarget] = lizCurr;
            textBox[0] = scrStringVal("x_is_defending", global.g19_lizName[lizCurr]);
            battleStep = 90;
        }
        else if (currAction == ACTION_HEAL)
        {
            healDeal = ds_grid_get(global.g19_dsItem, currItem, 3) * 10;
            healDeal = floor(healDeal * scrRandomRange(0.9, 1.1));
            textBox[0] = scrStringVal("x_heals_y", global.g19_lizName[lizCurr], global.g19_lizName[currTarget]);
            battleStep = 30;
        }
        else if (currAction == ACTION_REVIVE)
        {
            textBox[0] = scrStringVal("x_revives_y", global.g19_lizName[lizCurr], global.g19_lizName[currTarget]);
            battleStep = 35;
        }
        else if (currAction == ACTION_PASS)
        {
            textBox[0] = scrStringVal("x_passed", global.g19_lizName[lizCurr]);
            battleStep = 90;
        }
    }
    
    if (battleStep == 10)
    {
        if (fire2pressed)
        {
            currItemType = ds_grid_get(global.g19_dsItem, global.g19_invEquip[currHand[lizCurr]], 1);
            var fxS;
            
            if (currItemType == 0)
            {
                scrSfx(soundAttackSpear, 35);
                fxS = s19_AtkSpear;
            }
            else if (currItemType == 1)
            {
                scrSfx(soundAttackHammer, 35);
                fxS = s19_AtkHammer;
            }
            else if (currItemType == 2)
            {
                scrSfx(soundAttackShield, 35);
                fxS = s19_AtkShield;
            }
            else
            {
                scrSfx(soundBombExplode, 50);
                fxS = s19_AtkBomb;
            }
            
            var fx = scrFX(fxS, 0.2, camera_get_view_x(view_get_camera(0)) + eX[currTarget], camera_get_view_y(view_get_camera(0)) + eYOff[currTarget]);
            fx.depth = depth - 5;
            textBox[0] = "";
            battleStep++;
        }
    }
    else if (battleStep == 11)
    {
        if (tBattle++ >= 12)
        {
            tBattle = 0;
            global.g19_invUses[currHand[lizCurr]]--;
            
            if (damageDeal == -1 || eLife[currTarget] < 1)
            {
                textBox[0] = scrStringVal("x_missed", global.g19_lizName[lizCurr]);
                battleStep = 90;
            }
            else
            {
                eLife[currTarget] -= damageDeal;
                textBox[0] = scrStringVal("x_takes_y_damage", eName[currTarget], string(damageDeal));
                
                if (criticalHit)
                {
                    textBox[1] = textBox[0];
                    textBox[0] = scrString("critical_hit");
                    textBoxLines = 2;
                }
                
                eFlick[currTarget] = 16;
                
                if (elmBoost == 1)
                {
                    if (elmAtk == 0)
                        scrSfx(soundEnemyDamageSlime, 40);
                    else if (elmAtk == 1)
                        scrSfx(soundEnemyDamageShell, 40);
                    else if (elmAtk == 2)
                        scrSfx(soundEnemyDamageElec, 40);
                    
                    eDmgCol[currTarget] = elmAtk;
                    enemyShake = 15;
                    var fxdir = scrIRandomRange(0, 11) * 10;
                    
                    for (var i = 0; i < 3; i++)
                    {
                        var fxdir2 = fxdir + (i * 120) + scrIRandomRange(-45, 45);
                        var fxx = camera_get_view_x(view_get_camera(0)) + eX[currTarget] + 24 + lengthdir_x(28, fxdir2);
                        var fxy = camera_get_view_y(view_get_camera(0)) + eYOff[currTarget] + eYSine[currTarget] + 24 + lengthdir_y(28, fxdir2);
                        var fx = instance_create(fxx, fxy, o19_ElementalHit);
                        fx.t = scrIRandomRange(0, 15);
                        fx.type = elmAtk;
                        fx.speed = scrRandomRange(0.5, 1);
                        fx.direction = fxdir2;
                        fx.depth = depth - 10;
                    }
                }
                else
                {
                    scrSfx(soundEnemyDamageDefault, 40);
                }
                
                if (lizLeech)
                {
                    if (healDeal == -1)
                        healDeal = 0;
                    
                    healDeal += floor(damageDeal * 0.5);
                }
                
                if (eLife[currTarget] > 0)
                {
                    if (eSpiked[currTarget] && !(currItem >= 40 && currItem < 60))
                    {
                        damageDeal = -1;
                        
                        while (damageDeal == -1)
                            damageDeal = scr19_BattleDmg(30, 0, -1, coreDef[lizCurr], -1);
                        
                        if (damageDeal >= global.g19_life[lizCurr])
                            damageDeal = global.g19_life[lizCurr] - 1;
                        
                        battleStep = 70;
                    }
                    else if (healDeal >= 0)
                    {
                        battleStep = 40;
                    }
                    else
                    {
                        battleStep = 90;
                    }
                }
                else
                {
                    battleStep = 80;
                }
            }
        }
    }
    else if (battleStep == 20)
    {
        if (fire2pressed)
        {
            scrSfx(soundEnemyDefend, 30);
            eDraw[eDefendee] = false;
            eXPrev = eX[currTarget];
            eX[currTarget] = eX[eDefendee];
            textBox[0] = scrStringVal("x_blocks", eName[currTarget]);
            battleStep = 10;
        }
    }
    else if (battleStep == 30)
    {
        if (fire2pressed)
        {
            textBox[0] = "";
            battleStep++;
        }
    }
    else if (battleStep == 31)
    {
        if (tBattle++ >= 12)
        {
            tBattle = 0;
            global.g19_invUses[currHand[lizCurr]]--;
            
            if (!global.g19_alive[currTarget])
            {
                textBox[0] = scrStringVal("x_missed", global.g19_lizName[lizCurr]);
                battleStep = 90;
            }
            else
            {
                scrSfx(soundHeal, 40);
                
                if ((global.g19_life[currTarget] + healDeal) > lifeMax[currTarget])
                    healDeal = lifeMax[currTarget] - global.g19_life[currTarget];
                
                global.g19_life[currTarget] += healDeal;
                textBox[0] = scrStringVal("x_regains_y_health", global.g19_lizName[currTarget], string(healDeal));
                healDeal = -1;
                battleStep = 90;
            }
        }
    }
    else if (battleStep == 35)
    {
        if (fire2pressed)
        {
            textBox[0] = "";
            battleStep++;
        }
    }
    else if (battleStep == 36)
    {
        if (tBattle++ >= 12)
        {
            tBattle = 0;
            global.g19_invUses[currHand[lizCurr]]--;
            
            if (global.g19_alive[currTarget])
            {
                textBox[0] = scrStringVal("x_missed", global.g19_lizName[lizCurr]);
                battleStep = 90;
            }
            else
            {
                scrSfx(soundRevive, 40);
                global.g19_alive[currTarget] = true;
                global.g19_life[currTarget] = lifeMax[currTarget];
                lizRevived[currTarget] = true;
                textBox[0] = scrStringVal("x_back_to_life", global.g19_lizName[currTarget]);
                battleStep = 90;
            }
        }
    }
    else if (battleStep == 40)
    {
        if (fire2pressed)
        {
            scrSfx(soundLeech, 40);
            textBox[0] = "";
            textBox[1] = "";
            battleStep++;
        }
    }
    else if (battleStep == 41)
    {
        if (tBattle++ == 12)
        {
            tBattle = 0;
            
            if ((global.g19_life[lizCurr] + healDeal) > lifeMax[lizCurr])
                healDeal = lifeMax[lizCurr] - global.g19_life[lizCurr];
            
            global.g19_life[lizCurr] += healDeal;
            textBox[0] = scrStringVal("x_regains_y_health", global.g19_lizName[lizCurr], string(healDeal));
            healDeal = -1;
            battleStep = 90;
        }
    }
    else if (battleStep == 50)
    {
        if (fire2pressed)
        {
            t = 0;
            battleState = 100;
        }
    }
    else if (battleStep == 55)
    {
        if (fire2pressed)
        {
            scrInputClear();
            eCurr = 0;
            
            while (!eAlive[eCurr])
                eCurr++;
            
            damageDeal = 0;
            healDeal = -1;
            battleStep = 0;
            battleState = 2;
        }
    }
    else if (battleStep == 70)
    {
        if (fire2pressed)
        {
            scrSfx(soundPlayerDamageB[scrChoose(0, 1, 2)], 45);
            lifePre[lizCurr] = global.g19_life[lizCurr];
            tDamageFeedback[lizCurr] = 20;
            global.g19_life[lizCurr] -= damageDeal;
            screenShake = 16;
            textBox[0] = scrString("ouch");
            textBox[1] = scrStringVal("x_takes_y_damage", global.g19_lizName[lizCurr], string(damageDeal));
            textBoxLines = 2;
            
            if (healDeal >= 0)
                battleStep = 40;
            else
                battleStep = 90;
        }
    }
    else if (battleStep == 80)
    {
        if (fire2pressed)
        {
            scrSfx(eDeathSound[currTarget], 50);
            textBoxLines = 1;
            eAlive[currTarget] = false;
            textBox[0] = scrStringVal("x_is_dead", eName[currTarget]);
            var fxx = camera_get_view_x(view_get_camera(0)) + eX[currTarget];
            var fxy = camera_get_view_y(view_get_camera(0)) + eYOff[currTarget] + eYSine[currTarget];
            var fx = instance_create(fxx, fxy, o19_enemyDeath);
            fx.sprite_index = eSprite[currTarget];
            fx.image_index = eImgDeath[currTarget];
            fx.depth = depth - 15;
            battleStep++;
        }
    }
    else if (battleStep == 81)
    {
        if (tBattle++ >= 32)
        {
            tBattle = 0;
            var victory = true;
            
            for (var i = 0; i < eCount; i++)
            {
                if (eAlive[i])
                {
                    victory = false;
                    break;
                }
            }
            
            if (healDeal >= 0 && !victory)
                battleStep = 40;
            else
                battleStep = 90;
        }
    }
    else if (battleStep == 90)
    {
        if (fire2pressed)
        {
            scrInputClear();
            textBoxLines = 1;
            battleStep = 0;
            var victory = true;
            
            for (var i = 0; i < eCount; i++)
            {
                if (eAlive[i])
                {
                    victory = false;
                    break;
                }
            }
            
            if (eDefendee != -1)
            {
                eDraw[eDefendee] = true;
                eX[currTarget] = eXPrev;
                eDefendee = -1;
            }
            
            if (!victory)
            {
                var nextPhase = false;
                lizCurr++;
                
                if (lizCurr > 2)
                {
                    nextPhase = true;
                }
                else
                {
                    while (!global.g19_alive[lizCurr] || lizRevived[lizCurr])
                    {
                        lizCurr++;
                        
                        if (lizCurr > 2)
                        {
                            nextPhase = true;
                            break;
                        }
                    }
                }
                
                if (nextPhase)
                {
                    eCurr = 0;
                    
                    while (!eAlive[eCurr])
                        eCurr++;
                    
                    damageDeal = 0;
                    healDeal = -1;
                    battleState = 2;
                }
            }
            else
            {
                if (bossBattle)
                    muteBGM();
                
                scrSfx(soundBattleWin, 70);
                textBox[0] = scrString("you_win");
                battleState = 8;
            }
        }
    }
}

if (battleState == 2)
{
    if (battleStep == 0)
    {
        currAction = scr19_EnemyAI(eType[eCurr]);
        eActionPrev[eCurr] = currAction;
        
        if (currAction == ACTION_ATTACK || currAction == ACTION_ATTACK_TARGETED || currAction == ACTION_ATTACK_DOUBLE || currAction == ACTION_ATTACK_WEAKEST)
        {
            eImg[eCurr] = 1;
            
            if (currAction == ACTION_ATTACK || currAction == ACTION_ATTACK_DOUBLE)
            {
                currTarget = scrIRandomRange(0, 2);
                
                while (!global.g19_alive[currTarget])
                    currTarget = scrIRandomRange(0, 2);
            }
            else if (currAction == ACTION_ATTACK_WEAKEST)
            {
                currTarget = 0;
                var lifeRef = 9999;
                
                for (var i = 0; i < 3; i++)
                {
                    if (global.g19_alive[i] && global.g19_life[i] < lifeRef)
                    {
                        lifeRef = global.g19_life[i];
                        currTarget = i;
                    }
                }
            }
            else if (currAction == ACTION_ATTACK_TARGETED)
            {
                currTarget = eTarget[eCurr];
            }
            
            textBox[0] = scrStringVal("x_attacks_y", eName[eCurr], global.g19_lizName[currTarget]);
            battleStep = 10;
            
            if (lizDefender[currTarget] != -1)
            {
                if (global.g19_alive[lizDefender[currTarget]])
                {
                    currTarget = lizDefender[currTarget];
                    battleStep = 20;
                }
            }
            
            lizElm = -1;
            
            for (var i = 0; i < 2; i++)
            {
                if (eElm[eCurr] == 0 && elmDef[currTarget][i] == 2)
                {
                    lizElm = 2;
                    break;
                }
                
                if (eElm[eCurr] == 1 && elmDef[currTarget][i] == 0)
                {
                    lizElm = 0;
                    break;
                }
                
                if (eElm[eCurr] == 2 && elmDef[currTarget][i] == 1)
                {
                    lizElm = 1;
                    break;
                }
            }
            
            var eAttCurr = eAtt[eCurr];
            
            if (currAction == ACTION_ATTACK_TARGETED)
                eAttCurr *= 1.5;
            
            damageDeal = scr19_BattleDmg(eAttCurr, 0, eElm[eCurr], coreDef[currTarget], lizElm);
            
            if (!global.g19_alive[currTarget])
                damageDeal = -1;
        }
        else if (currAction == ACTION_ARM)
        {
            scrSfx(soundEnemyArm, 30);
            eImg[eCurr] = 2;
            currTarget = scrIRandomRange(0, 2);
            
            while (!global.g19_alive[currTarget])
                currTarget = scrIRandomRange(0, 2);
            
            eTarget[eCurr] = currTarget;
            textBox[0] = scrStringVal("x_looks_at_y", eName[eCurr], global.g19_lizName[currTarget]);
            battleStep = 90;
        }
        else if (currAction == ACTION_HEAL)
        {
            eImg[eCurr] = 2;
            currTarget = scrIRandomRange(0, eCount - 1);
            
            while (!eAlive[currTarget])
                currTarget = scrIRandomRange(0, eCount - 1);
            
            healDeal = eAtt[eCurr] * 5;
            healDeal = floor(healDeal * scrRandomRange(0.9, 1.1));
            textBox[0] = scrStringVal("x_heals_y", eName[eCurr], eName[currTarget]);
            battleStep = 30;
        }
        else if (currAction == ACTION_REVIVE)
        {
            eImg[eCurr] = 2;
            currTarget = 0;
            
            while (eAlive[currTarget])
                currTarget = scrIRandomRange(0, eCount - 1);
            
            textBox[0] = scrStringVal("x_revives_y", eName[eCurr], eName[currTarget]);
            battleStep = 35;
        }
        else if (currAction == ACTION_HIDE)
        {
            scrSfx(soundEnemyHide, 30);
            eImg[eCurr] = 2;
            eSpiked[eCurr] = true;
            textBox[0] = scrStringVal("x_hides", eName[eCurr]);
            battleStep = 90;
        }
        else if (currAction == ACTION_EXPOSE)
        {
            scrSfx(soundEnemyExpose, 30);
            eImg[eCurr] = 0;
            eSpiked[eCurr] = false;
            textBox[0] = scrStringVal("x_comes_back", eName[eCurr]);
            battleStep = 90;
        }
        else if (currAction == ACTION_PASS)
        {
            textBox[0] = scrStringVal("x_noodles_around", eName[eCurr]);
            battleStep = 90;
        }
    }
    
    if (battleStep == 10)
    {
        if (fire2pressed)
        {
            textBox[0] = "";
            battleStep++;
        }
    }
    else if (battleStep == 11)
    {
        if (tBattle++ >= 12)
        {
            tBattle = 0;
            
            if (damageDeal == -1)
            {
                textBox[0] = scrStringVal("x_missed", eName[eCurr]);
                battleStep = 90;
            }
            else
            {
                lifePre[currTarget] = global.g19_life[currTarget];
                tDamageFeedback[currTarget] = 20;
                global.g19_life[currTarget] -= damageDeal;
                textBox[0] = scrStringVal("x_takes_y_damage", global.g19_lizName[currTarget], string(damageDeal));
                
                if (criticalHit)
                {
                    textBox[1] = textBox[0];
                    textBox[0] = scrString("critical_hit");
                    textBoxLines = 2;
                }
                
                if (lizElm == -1)
                {
                    scrSfx(soundPlayerDamageB[scrChoose(0, 1, 2)], 30);
                    screenShake = 16;
                }
                else
                {
                    scrSfx(soundPlayerDamageA, 30);
                    screenShake = 0;
                }
                
                if (eLeech[eCurr])
                {
                    if (damageDeal != -1)
                    {
                        if (healDeal == -1)
                            healDeal = 0;
                        
                        healDeal += floor(damageDeal * 0.5);
                    }
                }
                
                if (global.g19_life[currTarget] > 0)
                {
                    if (lizSpiked[currTarget])
                    {
                        damageDeal = -1;
                        
                        while (damageDeal == -1)
                            damageDeal = scr19_BattleDmg(30, 0, -1, eDef[eCurr], -1);
                        
                        if (damageDeal >= eLife[eCurr])
                            damageDeal = eLife[eCurr] - 1;
                        
                        battleStep = 70;
                    }
                    else if (healDeal >= 0 && currAction != ACTION_ATTACK_DOUBLE)
                    {
                        battleStep = 40;
                    }
                    else
                    {
                        battleStep = 90;
                    }
                }
                else
                {
                    global.g19_life[currTarget] = 0;
                    global.g19_alive[currTarget] = false;
                    battleStep = 80;
                }
            }
        }
    }
    else if (battleStep == 20)
    {
        if (fire2pressed)
        {
            textBox[0] = scrStringVal("x_defends", global.g19_lizName[currTarget]);
            battleStep = 10;
        }
    }
    else if (battleStep == 30)
    {
        if (fire2pressed)
        {
            scrSfx(soundHeal, 40);
            textBox[0] = "";
            var fxx = camera_get_view_x(view_get_camera(0)) + eX[currTarget] + 24;
            var fxy = camera_get_view_y(view_get_camera(0)) + eYOff[currTarget] + eYSine[currTarget] + 24;
            var fx = instance_create(fxx, fxy, o19_FxHeal);
            fx.depth = depth - 10;
            battleStep++;
        }
    }
    else if (battleStep == 31)
    {
        if (tBattle++ >= 12)
        {
            tBattle = 0;
            
            if ((eLife[currTarget] + healDeal) > eLifeMax[currTarget])
                healDeal = eLifeMax[currTarget] - eLife[currTarget];
            
            eLife[currTarget] += healDeal;
            textBox[0] = scrStringVal("x_regains_y_health", eName[currTarget], string(healDeal));
            battleStep = 90;
        }
    }
    else if (battleStep == 35)
    {
        if (fire2pressed)
        {
            textBox[0] = "";
            var fxx = camera_get_view_x(view_get_camera(0)) + eX[currTarget] + 24;
            var fxy = camera_get_view_y(view_get_camera(0)) + eYOff[currTarget] + eYSine[currTarget] + 24;
            var fx = instance_create(fxx, fxy, o19_FxHeal);
            fx.depth = depth - 10;
            battleStep++;
        }
    }
    else if (battleStep == 36)
    {
        if (tBattle++ >= 12)
        {
            scrSfx(soundRevive, 40);
            tBattle = 0;
            eAlive[currTarget] = 1;
            eLife[currTarget] = eLifeMax[currTarget];
            eRevived[currTarget] = true;
            textBox[0] = scrStringVal("x_back_to_life", eName[currTarget]);
            battleStep = 90;
        }
    }
    else if (battleStep == 40)
    {
        if (fire2pressed)
        {
            scrSfx(soundLeech, 40);
            textBox[0] = "";
            textBox[1] = "";
            eImg[eCurr] = 0;
            var fxx = camera_get_view_x(view_get_camera(0)) + eX[eCurr] + 24;
            var fxy = camera_get_view_y(view_get_camera(0)) + eYOff[eCurr] + eYSine[eCurr] + 24;
            var fx = instance_create(fxx, fxy, o19_FxHeal);
            fx.depth = depth - 10;
            battleStep++;
        }
    }
    else if (battleStep == 41)
    {
        if (tBattle++ >= 12)
        {
            tBattle = 0;
            
            if ((eLife[eCurr] + healDeal) > eLifeMax[eCurr])
                healDeal = eLifeMax[eCurr] - eLife[eCurr];
            
            eLife[eCurr] += healDeal;
            textBox[0] = scrStringVal("x_regains_y_health", eName[eCurr], string(healDeal));
            battleStep = 90;
        }
    }
    else if (battleStep == 70)
    {
        if (fire2pressed)
        {
            scrSfx(soundEnemyDamageDefault, 40);
            eFlick[eCurr] = 16;
            eLife[eCurr] -= damageDeal;
            textBox[0] = scrString("ouch");
            textBox[1] = scrStringVal("x_takes_y_damage", eName[eCurr], string(damageDeal));
            textBoxLines = 2;
            
            if (healDeal >= 0 && currAction != ACTION_ATTACK_DOUBLE)
                battleStep = 40;
            else
                battleStep = 90;
        }
    }
    else if (battleStep == 80)
    {
        if (fire2pressed)
        {
            scrSfx(soundPlayerDie, 40);
            textBoxLines = 1;
            textBox[0] = scrStringVal("x_is_dead", global.g19_lizName[currTarget]);
            var gameover = true;
            
            for (var i = 0; i < 3; i++)
            {
                if (global.g19_alive[i])
                {
                    gameover = false;
                    break;
                }
            }
            
            if (healDeal >= 0 && currAction != ACTION_ATTACK_DOUBLE && !gameover)
                battleStep = 40;
            else
                battleStep = 90;
        }
    }
    else if (battleStep == 90)
    {
        if (fire2pressed)
        {
            scrInputClear();
            textBoxLines = 1;
            battleStep = 0;
            
            if (currAction != ACTION_ARM && currAction != ACTION_HIDE && currAction != ACTION_ATTACK_DOUBLE)
                eImg[eCurr] = 0;
            
            var gameover = true;
            
            for (var i = 0; i < 3; i++)
            {
                if (global.g19_alive[i])
                {
                    gameover = false;
                    break;
                }
            }
            
            if (!gameover)
            {
                if (currAction != ACTION_ATTACK_DOUBLE)
                {
                    var nextPhase = false;
                    healDeal = -1;
                    eCurr++;
                    
                    if (eCurr > (eCount - 1))
                    {
                        nextPhase = true;
                    }
                    else
                    {
                        while (!eAlive[eCurr] || eRevived[eCurr])
                        {
                            eCurr++;
                            
                            if (eCurr > (eCount - 1))
                            {
                                nextPhase = true;
                                break;
                            }
                        }
                    }
                    
                    if (nextPhase)
                        scr19_BattleRefresh();
                }
            }
            else
            {
                mute(soundPlayerDie);
                scrBGM(bgm19_stingLose, false);
                t = 0;
                battleState = 9;
            }
        }
    }
}

if (battleState == 8)
{
    if (tInputDly)
    {
        tInputDly--;
    }
    else if (fire2pressed)
    {
        if (battleStep == 0)
        {
            textBoxLines = 2;
            var sumAdd = 0;
            
            for (var i = 0; i < eCount; i++)
                sumAdd += eCashWorth[i];
            
            global.g19_cash = min(global.g19_cash + sumAdd, 9999);
            drawCoin = true;
            textBox[0] = scrStringVal("acquired_x", "%" + string(sumAdd));
            
            if (scrIRandomRange(0, 99) < relicRewardChance)
            {
                drawRelic = true;
                textBox[1] = scrStringVal("acquired_x", "%");
                
                if (global.g19_relicStock[relicRewardType] < 9)
                    global.g19_relicStock[relicRewardType]++;
                
                textBoxLines++;
            }
            
            sumAdd = 0;
            
            if (global.g19_level < 16)
            {
                for (var i = 0; i < eCount; i++)
                    sumAdd += eXpWorth[i];
            }
            
            global.g19_experience += sumAdd;
            textBox[textBoxLines - 1] = scrStringVal("acquired_x_experience", string(sumAdd));
            
            if (global.g19_experience >= expNeed[global.g19_level])
                battleStep = 8;
            else
                battleStep = 9;
        }
        else if (battleStep == 8)
        {
            scrSfx(soundLevelUp, 71);
            tInputDly = 60;
            global.g19_experience -= expNeed[global.g19_level];
            global.g19_level++;
            scr19_PlayerLevel();
            textBox[0] = scrString("level_up");
            battleStep = 9;
        }
        else if (battleStep == 9)
        {
            t = 0;
            drawCoin = false;
            drawRelic = false;
            battleState = 100;
        }
    }
}
else if (battleState == 100)
{
    if (t == 0)
    {
        if (bgmMode == 0)
            muteBGM();
    }
    
    if (t++ >= 30)
    {
        t = 0;
        
        if (eSetCurr == 90)
        {
            xBattleBG = 384;
            yBattleBG = 0;
            global.g19_doorOpen[10] = true;
        }
        else if (eSetCurr == 91)
        {
            scrBGM(bgm19_end);
            endingType = 0;
            
            if (global.g19_emblem[0] && global.g19_emblem[1] && global.g19_emblem[2])
                endingType = 1;
            
            if (endingType == 0)
                scrWin(global.GOLD_WIN);
            else
                scrWin(global.CHERRY_WIN);
            
            scrSaveGame(0);
            state = 9;
            exit;
        }
        
        tSpawn = min(tSpawn + 200, 600);
        
        with (o19__allPar)
            active = true;
        
        oPlayer.swimActive = true;
        oPlayer.inputDly = 1;
        oPlayer.iFrames = 300;
        state = 1;
        exit;
    }
}

if (battleState == 9)
{
    if (t++ >= 240)
    {
        t = 0;
        battleState = 99;
    }
}
else if (battleState == 99)
{
    if (t++ >= 30)
        scrExitToTitleScreen();
}

for (var i = 0; i < eCount; i++)
{
    if (eFlick[i])
    {
        eFlick[i]--;
        
        if (eFlick[i] <= 0)
            eDmgCol[i] = -1;
    }
}
