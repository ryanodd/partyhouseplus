function scr12_BattleEnemyMove()
{
    var _playersAllStopped = true;
    var obj = -4;
    protector = -1;
    
    for (var i = 0; i < numPlayers; i++)
    {
        if (battleParty[i].state != 0)
            _playersAllStopped = false;
        
        if (!scr12_PartyIsHurt(party[i].hp, party[i].hpMax) && battleParty[i].protect)
            protector = i;
    }
    
    if (_playersAllStopped)
    {
        for (var i = 0; i < 8; i++)
        {
            if (instance_exists(enemies[i]))
            {
                if (!enemies[i].moved)
                {
                    allMoved = false;
                    enemies[i].turnCount += enemies[i].spd;
                    
                    if (enemies[i].turnCount >= battleTurnThresh)
                    {
                        if (numPlayers == 2)
                            n = rand(1, 8);
                        else if (numPlayers == 3)
                            n = rand(1, 10);
                        else if (numPlayers == 4)
                            n = rand(1, 12);
                        else
                            n = 1;
                        
                        if (n <= 5)
                            target = 0;
                        else if (n <= 8)
                            target = 1;
                        else if (n <= 10)
                            target = 2;
                        else
                            target = 3;
                        
                        n = target;
                        
                        while (party[target].hp < 1)
                        {
                            target++;
                            
                            if (target >= numPlayers)
                                target = 0;
                            
                            if (target == n)
                                break;
                        }
                        
                        player = party[target];
                        enemy = enemies[i];
                        enemy.moved = true;
                        var _strEnemyName = scr12_EnemyGetName(enemy.name);
                        n = rand(0, 7);
                        m = 0;
                        ally = enemies[n];
                        
                        while (ally == -4 || ally == enemy)
                        {
                            n++;
                            
                            if (n > 7)
                                n = 0;
                            
                            ally = enemies[n];
                            m++;
                            
                            if (m > 7)
                                break;
                        }
                        
                        var _noAlly = false;
                        
                        if (ally == enemy || ally == -4)
                            _noAlly = true;
                        
                        miscCount = 50;
                        enemy.stepForwardCount = miscCount;
                        n = rand(1, 100);
                        m = 0;
                        
                        if (enemy.spNum == 0)
                            n = 101;
                        else
                            m = rand(0, enemy.spNum - 1);
                        
                        if (enemy.spEffect[m] == ENEMY_SP_HEAL_SELF && enemy.hp == enemy.hpMax)
                            n = 101;
                        else if (enemy.spEffect[m] == ENEMY_SP_SUMMON && !instance_exists(o12_battleEnemyEmpty))
                            n = 101;
                        else if (enemy.spEffect[m] == ENEMY_SP_RAISE_ALLY_ATK && _noAlly)
                            n = 101;
                        else if (enemy.spEffect[m] == ENEMY_SP_HEAL_ALLY && _noAlly)
                            n = 101;
                        else if (enemy.spEffect[m] == ENEMY_SP_RAISE_ALLY_DEF && _noAlly)
                            n = 101;
                        
                        if (enemy.stunned)
                        {
                            battleParty[target].shakeCount = 0;
                            
                            if (rand(1, enemy.hp) > 99)
                            {
                                scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrStringVal("battle_enemy_can_move", _strEnemyName), 43, 2);
                                enemy.stunned = false;
                            }
                            else
                            {
                                scrDrawTextBoxOpenedExSplit(0, 160, 0, 48, -150, scrStringVal("battle_enemy_cant_move", _strEnemyName), 43, 2);
                            }
                        }
                        else if (n > enemy.spChance)
                        {
                            hitCount = 0;
                            damageTotal = 0;
                            
                            if (enemy.numShots > 1)
                            {
                                for (j = 0; j < enemy.numShots; j++)
                                {
                                    if (player.hp < 1 || scr12_BattleCheckPlayerEvasion(target))
                                    {
                                    }
                                    else
                                    {
                                        scr12_BattleProtectCheck();
                                        scr12_DamageCalc(target, enemies[i].atk, player.def);
                                        player.hp = scrSafeSub(player.hp, damage);
                                        damageTotal += damage;
                                        
                                        if (player.hp < 1)
                                        {
                                            if (player.hp < 1 && player.perkSURVIVE > 0 && rand(1, 100) < (player.perkSURVIVE * 15))
                                                player.hp = 1;
                                        }
                                        
                                        battleParty[target].shakeCount += 40;
                                        obj = instance_create(battleParty[target].x + rand(0, 32), battleParty[target].y + rand(0, 48), o12_battleDamage);
                                        obj.val = damage;
                                        obj.delay = 1 + (30 * hitCount);
                                        obj.alarm[0] = 999;
                                        obj.vspeed = 0;
                                        obj.createPow = true;
                                        obj.visible = false;
                                        hitCount += 1;
                                    }
                                    
                                    if (numPlayers == 2)
                                        n = rand(1, 8);
                                    else if (numPlayers == 3)
                                        n = rand(1, 10);
                                    else if (numPlayers == 4)
                                        n = rand(1, 12);
                                    else
                                        n = 1;
                                    
                                    if (n <= 5)
                                        target = 0;
                                    else if (n <= 8)
                                        target = 1;
                                    else if (n <= 10)
                                        target = 2;
                                    else
                                        target = 3;
                                    
                                    n = target;
                                    
                                    while (party[target].hp < 1)
                                    {
                                        target += 1;
                                        
                                        if (target > (numPlayers - 1))
                                            target = 0;
                                        
                                        if (target == n)
                                            break;
                                    }
                                    
                                    player = party[target];
                                    enemy.moved = true;
                                }
                                
                                if (damageTotal == 0)
                                {
                                    scrSfx(soundAttackMiss, 60);
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_attacks", _strEnemyName), scrString("battle_enemy_misses"), "");
                                }
                                else
                                {
                                    scrSfx(soundPlayerDamage, 60);
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_attacks_dam", _strEnemyName, damageTotal), "", "");
                                }
                            }
                            else if (scr12_BattleCheckPlayerEvasion(target))
                            {
                                scrSfx(soundAttackMiss, 60);
                                battleParty[target].shakeCount = 0;
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_hits_try", _strEnemyName, player.name), scrString("battle_enemy_misses"), "");
                            }
                            else
                            {
                                scr12_BattleProtectCheck();
                                scr12_DamageCalc(target, enemies[i].atk, player.def);
                                player.hp = scrSafeSub(player.hp, damage);
                                
                                if (player.hp < 1)
                                {
                                    if (player.hp < 1 && player.perkSURVIVE > 0 && rand(1, 100) < (player.perkSURVIVE * 15))
                                    {
                                        scrSfx(soundPlayerDamage, 60);
                                        player.hp = 1;
                                        
                                        if (global.language == global.LANG_FRENCH)
                                            scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_hits_for_damage", _strEnemyName, damage, player.name), scrStringVal("battle_defies_death", player.name), "");
                                        else
                                            scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_hits_for_damage", _strEnemyName, player.name, damage), scrStringVal("battle_defies_death", player.name), "");
                                    }
                                    else
                                    {
                                        scrSfx(soundPlayerDie, 60);
                                        
                                        if (global.language == global.LANG_FRENCH)
                                            scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_hits_for_damage", _strEnemyName, damage, player.name), scrStringVal("battle_falls_dead", player.name), "");
                                        else
                                            scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_hits_for_damage", _strEnemyName, player.name, damage), scrStringVal("battle_falls_dead", player.name), "");
                                    }
                                }
                                else
                                {
                                    scrSfx(soundPlayerDamage, 60);
                                    
                                    if (global.language == global.LANG_FRENCH)
                                        scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_hits_for_damage", _strEnemyName, damage, player.name), scrStringVal("battle_shrieks", player.name), "");
                                    else
                                        scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_hits_for_damage", _strEnemyName, player.name, damage), scrStringVal("battle_shrieks", player.name), "");
                                }
                                
                                battleParty[target].shakeCount = 40;
                                tx = viewx + 64;
                                ty = viewy + 8 + (40 * target);
                                obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_BattleFXPow);
                                obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_battleDamage);
                                obj.val = damage;
                            }
                        }
                        else
                        {
                            n = m;
                            var _special = enemy.spEffect[n];
                            var _specialName = enemy.spName[n];
                            
                            if (_special == ENEMY_SP_BLIND || _special == ENEMY_SP_POISON || _special == ENEMY_SP_PARALYZE || _special == ENEMY_SP_CONFUSE)
                            {
                                str2 = "";
                                scr12_DamageCalc(target, ceil(enemies[i].atk * 0.7), player.def);
                                
                                if (scr12_BattleCheckPlayerEvasion(target))
                                {
                                    scrSfx(soundAttackMiss, 60);
                                    damage = 0;
                                    battleParty[target].shakeCount = 0;
                                    str2 = scrString("battle_enemy_misses");
                                }
                                else if (rand(0, 100) <= party[target].res)
                                {
                                    scrSfx(soundPlayerDamage, 60);
                                    scr12_BattleProtectCheck();
                                    player.hp = scrSafeSub(player.hp, damage);
                                    
                                    if (player.hp < 1 && player.perkSURVIVE > 0 && rand(1, 100) < (player.perkSURVIVE * 15))
                                    {
                                        player.hp = 1;
                                        str2 = scrStringVal("battle_defies_death", player.name);
                                    }
                                    else if (player.hp < 1)
                                    {
                                        scrSfx(soundPlayerDie, 60);
                                        str2 = scrStringVal("battle_falls_dead", player.name);
                                    }
                                    else if (_special == ENEMY_SP_BLIND)
                                    {
                                        str2 = scrStringVal("battle_resists_blind", player.name);
                                    }
                                    else if (_special == ENEMY_SP_POISON)
                                    {
                                        str2 = scrStringVal("battle_resists_poison", player.name);
                                    }
                                    else if (_special == ENEMY_SP_PARALYZE)
                                    {
                                        str2 = scrStringVal("battle_resists_paralysis", player.name);
                                    }
                                    else if (_special == ENEMY_SP_CONFUSE)
                                    {
                                        str2 = scrStringVal("battle_resists_confusion", player.name);
                                    }
                                }
                                else
                                {
                                    scr12_BattleProtectCheck();
                                    player.hp = scrSafeSub(player.hp, damage);
                                    
                                    if (player.hp > 0)
                                    {
                                        if (_special == ENEMY_SP_BLIND)
                                        {
                                            scrSfx(soundAttackBlind, 60);
                                            str2 = scrStringVal("battle_blind", player.name);
                                            battleParty[target].blind = true;
                                        }
                                        else if (_special == ENEMY_SP_POISON)
                                        {
                                            scrSfx(soundAttackPoison, 60);
                                            str2 = scrStringVal("battle_poison", player.name);
                                            battleParty[target].poisoned = true;
                                        }
                                        else if (_special == ENEMY_SP_PARALYZE)
                                        {
                                            scrSfx(soundAttackStun, 60);
                                            str2 = scrStringVal("battle_paralysis", player.name);
                                            battleParty[target].stunned = true;
                                            battleParty[target].stunCount = 0;
                                        }
                                        else if (_special == ENEMY_SP_CONFUSE)
                                        {
                                            scrSfx(soundAttackConfuse, 60);
                                            str2 = scrStringVal("battle_confusion", player.name);
                                            battleParty[target].confused = true;
                                        }
                                    }
                                    else if (player.hp < 1)
                                    {
                                        if (player.perkSURVIVE > 0 && rand(1, 100) < (player.perkSURVIVE * 15))
                                        {
                                            scrSfx(soundPlayerDamage, 60);
                                            player.hp = 1;
                                            str2 = scrStringVal("battle_defies_death", player.name);
                                            
                                            if (_special == ENEMY_SP_BLIND)
                                            {
                                                battleParty[target].blind = true;
                                            }
                                            else if (_special == ENEMY_SP_POISON)
                                            {
                                                battleParty[target].poisoned = true;
                                            }
                                            else if (_special == ENEMY_SP_PARALYZE)
                                            {
                                                battleParty[target].stunned = true;
                                                battleParty[target].stunCount = 0;
                                            }
                                            else if (_special == ENEMY_SP_CONFUSE)
                                            {
                                                battleParty[target].confused = true;
                                            }
                                        }
                                        else
                                        {
                                            scrSfx(soundPlayerDie, 60);
                                            str2 = scrStringVal("battle_falls_dead", player.name);
                                        }
                                    }
                                }
                                
                                if (damage > 0)
                                {
                                    tx = viewx + 64;
                                    ty = viewy + 8 + (40 * target);
                                    obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_BattleFXPow);
                                    obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_battleDamage);
                                    obj.val = damage;
                                    battleParty[target].shakeCount = 40;
                                }
                                
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses_x", _strEnemyName, scr12_SkillGetName(_specialName)), str2, "");
                            }
                            else if (_special == ENEMY_SP_PARTY_DAMAGE)
                            {
                                target = -1;
                                
                                for (p = 0; p < numPlayers; p++)
                                {
                                    if (party[p].hp > 0)
                                    {
                                        player = party[p];
                                        scr12_DamageCalc(p, ceil(enemy.atk / 2), party[p].def);
                                        
                                        if (scr12_BattleCheckPlayerEvasion(p))
                                            d = 1;
                                        else
                                            d = rand(ceil(damage), ceil(damage * 1.5));
                                        
                                        party[p].hp = scrSafeSub(party[p].hp, d);
                                        
                                        if (party[p].hp < 1 && party[p].perkSURVIVE > 0 && rand(1, 100) < (party[p].perkSURVIVE * 15))
                                            party[p].hp = 1;
                                        
                                        if (party[p].hp > 0)
                                            scrSfx(soundPlayerDamage, 58);
                                        else
                                            scrSfx(soundPlayerDie, 60);
                                        
                                        tx = viewx + 64;
                                        ty = viewy + 8 + (40 * p);
                                        obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_BattleFXPow);
                                        obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_battleDamage);
                                        obj.val = d;
                                        battleParty[p].shakeCount = miscCount;
                                    }
                                }
                                
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses_x", _strEnemyName, scr12_SkillGetName(_specialName)), scrString("battle_party_hit"), "");
                            }
                            else if (_special == ENEMY_SP_HEAL_SELF)
                            {
                                scrSfx(soundHeal, 60);
                                m = rand(ceil(enemy.hpMax / 10), ceil(enemy.hpMax / 5));
                                
                                if ((enemy.hp + m) > enemy.hpMax)
                                    m = enemy.hpMax - enemy.hp;
                                
                                enemy.hp += m;
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrString("battle_looks_refreshed"), "");
                                obj = instance_create(enemy.x + rand(0, 32), enemy.y + rand(0, 48), o12_battleDamage);
                                obj.type = 1;
                                obj.val = m;
                                battleParty[target].shakeCount = 0;
                            }
                            else if (_special == ENEMY_SP_SUMMON)
                            {
                                scrSfx(soundSummon, 60);
                                battleParty[target].shakeCount = 0;
                                obj = instance_nearest(enemy.x, enemy.y, o12_battleEnemyEmpty);
                                obj.summonType = enemy.summonType;
                                
                                with (obj)
                                {
                                    var _enemy = instance_create(x, y, o12_battleEnemy);
                                    scr12_SetupSmallEnemy(summonType, _enemy);
                                    _enemy.name = summonType;
                                    _enemy.atk = _enemy.atkMax;
                                    _enemy.def = _enemy.defMax;
                                    _enemy.evd = _enemy.evdMax;
                                    _enemy.spd = _enemy.spdMax;
                                    _enemy.battleID = battleID;
                                    o12__Game.enemies[battleID] = _enemy.id;
                                    o12__Game.battleXP += _enemy.xp;
                                    o12__Game.battleTeeth += _enemy.teeth;
                                    instance_destroy();
                                }
                                
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses_x", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_enemy_appears", scr12_EnemyGetName(enemy.summonType)), "");
                            }
                            else if (_special == ENEMY_SP_LEECH)
                            {
                                if (scr12_BattleCheckPlayerEvasion(target))
                                {
                                    scrSfx(soundAttackMiss, 60);
                                    damage = 0;
                                    battleParty[target].shakeCount = 0;
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_hits_try", _strEnemyName, player.name), scrString("battle_enemy_misses"), "");
                                }
                                else
                                {
                                    scrSfx(soundAttackLeech, 60);
                                    scr12_BattleProtectCheck();
                                    scr12_DamageCalc(target, enemies[i].atk, player.def);
                                    player.hp = scrSafeSub(player.hp, damage);
                                    battleParty[target].shakeCount = 40;
                                    
                                    if (player.hp < 1 && player.perkSURVIVE > 0 && rand(1, 100) < (player.perkSURVIVE * 15))
                                    {
                                        player.hp = 1;
                                        scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses_x", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_defies_death", player.name), "");
                                    }
                                    else
                                    {
                                        scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_enemy_leeches", player.name), "");
                                    }
                                    
                                    tx = viewx + 64;
                                    ty = viewy + 8 + (40 * target);
                                    obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_BattleFXPow);
                                    obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_battleDamage);
                                    obj.val = damage;
                                    damage = min(enemy.hpMax - enemy.hp, damage);
                                    enemy.hp += damage;
                                    
                                    if (enemy.hp > enemy.hpMax)
                                        enemy.hp = enemy.hpMax;
                                    
                                    obj = instance_create(enemy.x + rand(0, 32), enemy.y + rand(0, 48), o12_battleDamage);
                                    obj.type = 1;
                                    obj.val = damage;
                                }
                            }
                            else if (_special == ENEMY_SP_LOWER_DEF)
                            {
                                scrSfx(soundLowerStat, 60);
                                m = rand(0, 100);
                                
                                if (m <= party[target].res)
                                {
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses_x", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_player_resists", player.name), "");
                                }
                                else
                                {
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses_x", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_defense_lowered", player.name), "");
                                    player.def -= 10;
                                    
                                    if (player.def < 0)
                                        player.def = 0;
                                }
                            }
                            else if (_special == ENEMY_SP_RAISE_ALLY_ATK)
                            {
                                scrSfx(soundRaiseStat, 60);
                                ally.atk += 10;
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_attack_up", ally.name), "");
                                ally.shakeCount = 50;
                            }
                            else if (_special == ENEMY_SP_PARTY_POISON)
                            {
                                scrSfx(soundAttackPoison, 60);
                                
                                for (p = 0; p < numPlayers; p++)
                                {
                                    if (party[p].hp > 0)
                                    {
                                        m = rand(0, 100);
                                        
                                        if (m > party[p].res)
                                        {
                                            if (party[p].hp > 0)
                                                battleParty[p].poisoned = true;
                                        }
                                    }
                                }
                                
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses_x", _strEnemyName, scr12_SkillGetName(_specialName)), scrString("battle_poison_fills"), "");
                            }
                            else if (_special == ENEMY_SP_RAISE_SELF_ATK)
                            {
                                scrSfx(soundRaiseStat, 60);
                                enemy.atk += ceil(enemy.atk / 4);
                                
                                if (enemy.atk > 999)
                                    enemy.atk = 999;
                                
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrString("battle_their_attack"), "");
                            }
                            else if (_special == ENEMY_SP_INSTANT_DEATH)
                            {
                                if (player.hp > 1 && scr12_BattleCheckPlayerEvasion(target))
                                {
                                    scrSfx(soundAttackMiss, 60);
                                    damage = 0;
                                    battleParty[target].shakeCount = 0;
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrString("battle_enemy_misses"), "");
                                }
                                else if (player.hp > 1 && player.perkSURVIVE > 0 && rand(1, 100) < (player.perkSURVIVE * 25))
                                {
                                    scrSfx(soundPlayerDamage, 60);
                                    player.hp = 1;
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_defies_death", player.name), "");
                                }
                                else
                                {
                                    scrSfx(soundPlayerDie, 60);
                                    player.hp = 0;
                                    battleParty[target].shakeCount = 40;
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_player_dead", player.name), "");
                                }
                            }
                            else if (_special == ENEMY_SP_HEAL_ALLY)
                            {
                                scrSfx(soundHeal, 60);
                                m = rand(ceil(ally.hpMax / 10), ceil(ally.hpMax / 5));
                                
                                if ((ally.hp + m) > ally.hpMax)
                                    m = ally.hpMax - ally.hp;
                                
                                ally.hp += m;
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_ally_refreshed", ally.name), "");
                                obj = instance_create(ally.x + rand(0, 32), ally.y + rand(0, 48), o12_battleDamage);
                                obj.type = 1;
                                obj.val = m;
                                battleParty[target].shakeCount = 0;
                            }
                            else if (_special == ENEMY_SP_FLEE)
                            {
                                randTarget = rand(0, numPlayers - 1);
                                
                                if (party[randTarget].hp > 0 && party[randTarget].spd > enemy.spd)
                                {
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_tries_to_run", _strEnemyName), scrString("battle_cannot_escape"), "");
                                }
                                else
                                {
                                    scrSfx(soundBattleFlee, 60);
                                    battleXP -= enemy.xp;
                                    battleTeeth -= enemy.teeth;
                                    enemy.hp = 0;
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_tries_to_run", _strEnemyName), scrString("battle_escapes"), "");
                                }
                            }
                            else if (_special == ENEMY_SP_RAISE_SELF_DEF)
                            {
                                scrSfx(soundRaiseStat, 60);
                                enemy.def += 10;
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrString("battle_their_defense"), "");
                            }
                            else if (_special == ENEMY_SP_RAISE_ALLY_DEF)
                            {
                                scrSfx(soundRaiseStat, 60);
                                ally.def += 10;
                                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_defense_up", ally.name), "");
                                ally.shakeCount = 50;
                            }
                            else if (_special == ENEMY_SP_CRIT)
                            {
                                scr12_DamageCalc(target, rand(enemies[i].atk * 1.5, enemies[i].atk * 2), player.def);
                                
                                if (scr12_BattleCheckPlayerEvasion(target))
                                {
                                    scrSfx(soundAttackMiss, 60);
                                    damage = 0;
                                    battleParty[target].shakeCount = 0;
                                    scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_hits_try", _strEnemyName, player.name), scrString("battle_enemy_misses"), "");
                                }
                                else
                                {
                                    scrSfx(soundPlayerDamage, 60);
                                    scr12_BattleProtectCheck();
                                    player.hp = scrSafeSub(player.hp, damage);
                                    battleParty[target].shakeCount = 40;
                                    
                                    if (player.hp < 1 && player.perkSURVIVE > 0 && rand(1, 100) < (player.perkSURVIVE * 15))
                                    {
                                        player.hp = 1;
                                        scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses_x", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_defies_death", player.name), "");
                                    }
                                    else
                                    {
                                        scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_uses_x", _strEnemyName, scr12_SkillGetName(_specialName)), scrStringVal("battle_takes_damage", player.name, damage), "");
                                    }
                                }
                                
                                if (damage > 0)
                                {
                                    tx = viewx + 64;
                                    ty = viewy + 8 + (40 * target);
                                    obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_BattleFXPow);
                                    obj = instance_create(tx + rand(0, 32), ty + rand(0, 48), o12_battleDamage);
                                    obj.val = damage;
                                }
                            }
                        }
                        
                        substate = 4;
                        scr12_BattleEnemiesDied();
                        exit;
                    }
                }
            }
        }
        
        if (allMoved)
        {
            for (var i = 0; i < numPlayers; i++)
            {
                if (party[i].item != "")
                {
                    inv[party[i].itemSlot] = party[i].item;
                    party[i].item = "";
                }
            }
            
            currPlayer = 0;
            substate = 35;
        }
    }
}
