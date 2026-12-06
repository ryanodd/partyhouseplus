function scr12_BattlePartyUseSkill()
{
    player = party[currPlayer];
    target = battleParty[currPlayer].target;
    var _enemyTarget = true;
    var _xview = camera_get_view_x(view_get_camera(0));
    var _yview = camera_get_view_y(view_get_camera(0));
    var _buffFactor = player.perkSPIRIT * 0.5;
    
    if (party[currPlayer].skillType == SKILLTYPE_NOT_SINGLE_ALLY && !instance_exists(target))
        target = instance_nearest(_xview, _yview, o12_battleEnemy);
    
    str1 = "";
    
    if (player.skill == "HEAL" || player.skill == "HEAL2")
    {
        scrSfx(soundHeal, 60);
        target = party[target];
        _enemyTarget = false;
        
        if (target.hp > 0 && target.hp < target.hpMax)
        {
            var _hpRestore = scr12_SkillGetVal(player, target, player.skill);
            target.hp += _hpRestore;
            str1 = scrStringVal("battle_heal", target.name, _hpRestore);
            obj = instance_create(battleParty[battleParty[currPlayer].target].x + rand(0, 16), battleParty[battleParty[currPlayer].target].y + rand(0, 48), o12_battleDamage);
            obj.type = 1;
            obj.val = _hpRestore;
        }
        else
        {
            str1 = scrString("battle_skill_no");
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "REVIVE")
    {
        scrSfx(soundRevive, 60);
        target = party[target];
        _enemyTarget = false;
        
        if (target.hp < 1)
        {
            var _hpRestore = scr12_SkillGetVal(player, target, player.skill);
            target.hp += _hpRestore;
            str1 = scrStringVal("battle_revive", target.name);
            obj = instance_create(battleParty[battleParty[currPlayer].target].x + rand(0, 16), battleParty[battleParty[currPlayer].target].y + rand(0, 48), o12_battleDamage);
            obj.type = 1;
            obj.val = _hpRestore;
        }
        else
        {
            str1 = scrString("battle_skill_no");
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "ANTI")
    {
        scrSfx(soundHeal, 60);
        
        if (party[target].hp > 0 && battleParty[target].poisoned)
            str1 = scrStringVal("battle_anti", party[target].name);
        else
            str1 = scrString("battle_skill_no");
        
        battleParty[target].poisoned = false;
        player.sp -= scr12_SkillGetCost(player.skill);
        target = party[target];
        _enemyTarget = false;
    }
    else if (player.skill == "HOWL")
    {
        scrSfx(soundRaiseStat, 60);
        target = party[target];
        _enemyTarget = false;
        
        if (target.hp > 0)
        {
            n = 10;
            n += ceil(n * _buffFactor);
            target.atk += n;
            str1 = scrStringVal("battle_attack_up", target.name);
        }
        else
        {
            str1 = scrString("battle_skill_no");
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "SHIELD")
    {
        scrSfx(soundRaiseStat, 60);
        target = party[target];
        _enemyTarget = false;
        
        if (target.hp > 0)
        {
            n = 8;
            n += ceil(n * _buffFactor);
            target.def += n;
            str1 = scrStringVal("battle_defense_up", target.name);
        }
        else
        {
            str1 = scrString("battle_skill_no");
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "HAWKEYE")
    {
        scrSfx(soundFocus, 60);
        
        if (party[target].hp > 0)
            battleParty[target].focus = true;
        
        target = party[target];
        _enemyTarget = false;
        
        if (target.hp > 0)
            str1 = scrStringVal("battle_focus", target.name);
        else
            str1 = scrString("battle_skill_no");
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "FLAP")
    {
        target = party[target];
        _enemyTarget = false;
        
        if (target.hp < 1)
        {
            str1 = scrString("battle_skill_no");
        }
        else if (target.evd >= 80)
        {
            scrSfx(soundAttackMiss, 60);
            str1 = scrStringVal("battle_evade_max", target.name);
        }
        else
        {
            scrSfx(soundRaiseStat, 60);
            n = 6;
            n += ceil(n * _buffFactor);
            target.evd += n;
            
            if (target.evd > 80)
                target.evd = 80;
            
            str1 = scrStringVal("battle_evade_up", target.name);
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "REGEN" || player.skill == "2STEP" || player.skill == "WALTZ")
    {
        scrSfx(soundHeal, 60);
        player.sp -= scr12_SkillGetCost(player.skill);
        
        for (var i = 0; i < numPlayers; i++)
        {
            if (party[i] != -4)
            {
                if (player.skill == "WALTZ")
                    n = rand(20, 40);
                else
                    n = rand(10, 20);
                
                if (player.skill == "REGEN")
                    battleParty[i].stunned = false;
                
                n += ceil(n * _buffFactor);
                
                if (party[i].hp < 1)
                    n = 0;
                
                n = min(n, party[i].hpMax - party[i].hp);
                
                if (n > 0)
                {
                    party[i].hp += n;
                    obj = instance_create(battleParty[i].x + rand(0, 16), battleParty[i].y + rand(0, 48), o12_battleDamage);
                    obj.type = 1;
                    obj.val = n;
                }
            }
        }
        
        str1 = scrString("battle_party_heal");
    }
    else if (player.skill == "CHACHA")
    {
        scrSfx(soundRaiseStat, 60);
        n = 10;
        n += ceil(n * _buffFactor);
        
        for (var i = 0; i < numPlayers; i++)
        {
            if (party[i] != -4)
            {
                target = party[i];
                target.atk += n;
            }
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
        str1 = scrString("battle_party_attack_up");
    }
    else if (player.skill == "TANGO")
    {
        scrSfx(soundRaiseStat, 60);
        n = 10;
        n += ceil(n * _buffFactor);
        
        for (var i = 0; i < numPlayers; i++)
        {
            if (party[i] != -4)
            {
                target = party[i];
                target.evd += n;
            }
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
        str1 = scrString("battle_party_evade_up");
    }
    else if (player.skill == "GALLOP")
    {
        scrSfx(soundRaiseStat, 60);
        n = 18;
        n += ceil(n * _buffFactor);
        
        for (var i = 0; i < numPlayers; i++)
        {
            if (party[i] != -4)
            {
                target = party[i];
                target.spd += n;
            }
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
        str1 = scrString("battle_party_speed_up");
    }
    else if (player.skill == "FOCUS")
    {
        scrSfx(soundFocus, 60);
        battleParty[currPlayer].focus = true;
        player.sp -= scr12_SkillGetCost(player.skill);
        str1 = scrString("battle_focus_self");
    }
    else if (player.skill == "HARDEN")
    {
        scrSfx(soundRaiseStat, 60);
        n = 8;
        n += ceil(n * _buffFactor);
        player.def += n;
        player.sp -= scr12_SkillGetCost(player.skill);
        str1 = scrStringVal("battle_defense_up", player.name);
    }
    else if (player.skill == "PROTECT")
    {
        scrSfx(soundRaiseStat, 60);
        n = 15;
        n += ceil(n * _buffFactor);
        player.def += n;
        battleParty[currPlayer].protect = true;
        player.sp -= scr12_SkillGetCost(player.skill);
        str1 = scrStringVal("battle_protect", player.name);
    }
    else if (player.skill == "CONCEAL")
    {
        if (player.evd >= 80)
        {
            scrSfx(soundAttackMiss, 60);
            str1 = scrStringVal("battle_evade_max", player.name);
        }
        else
        {
            scrSfx(soundRaiseStat, 60);
            n = 12;
            n += ceil(n * _buffFactor);
            player.evd += n;
            
            if (player.evd > 80)
                player.evd = 80;
            
            str1 = scrStringVal("battle_evade_up", player.name);
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "BERSERK")
    {
        scrSfx(soundBerserk, 60);
        battleParty[currPlayer].berserk = true;
        battleParty[currPlayer].alarm[1] = 120;
        player.atk = floor(player.atk * 2);
        player.sp -= scr12_SkillGetCost(player.skill);
        str1 = scrString("battle_berserk");
    }
    else if (player.skill == "LEECH" || player.skill == "FANG" || player.skill == "CRUSH" || player.skill == "KICK" || player.skill == "STRIKE")
    {
        scrSfx(soundAttackSkill, 60);
        
        if (player.skill == "LEECH")
            n = rand(20, 60);
        else if (player.skill == "STRIKE")
            n = rand(60, 90);
        else if (player.skill == "FANG")
            n = rand(60, 100);
        else if (player.skill == "KICK")
            n = rand(100, 160);
        else if (player.skill == "CRUSH")
            n = rand(200, 280);
        
        if (player.skill == "KICK")
        {
            if (shots[miscCount] != 2)
                n -= target.def;
        }
        
        n = max(n, 1);
        n += ceil(n * _buffFactor);
        damage = n;
        target.hp = scrSafeSub(target.hp, damage);
        player.sp -= scr12_SkillGetCost(player.skill);
        target.shakeCount = 40;
        str1 = scrStringVal("battle_takes_damage", scr12_EnemyGetName(target.name), damage);
        
        if (player.skill == "KICK")
        {
            instance_create(target.x + rand(0, 32), target.y + rand(0, 64), o12_BattleFXKick);
        }
        else if (player.skill == "STRIKE")
        {
            obj = instance_create(target.x + rand(0, 32), target.y + rand(0, 64), o12_BattleFXKick);
            obj.sprite_index = s12_BattleFXStrike;
        }
        else if (player.skill != "LEECH")
        {
            obj = instance_create(target.x + rand(0, 32), target.y + rand(0, 64), o12_BattleFXPow);
            
            if (player.skill == "FANG" || player.skill == "CRUSH")
            {
                obj.sprite_index = s12_BattleFXTeeth;
                obj.image_speed = 0.2;
            }
        }
        
        obj = instance_create(target.x + rand(0, 32), target.y + rand(0, 64), o12_battleDamage);
        obj.val = damage;
        
        if (player.skill == "LEECH")
        {
            scrSfx(soundAttackLeech, 60);
            n = min(n, player.hpMax - player.hp);
            player.hp += n;
            obj = instance_create(battleParty[currPlayer].x + rand(0, 16), battleParty[currPlayer].y + rand(0, 48), o12_battleDamage);
            obj.type = 1;
            obj.val = n;
            obj = instance_create(target.x + (target.sprite_width / 2), target.y + (target.sprite_height / 2), o12_BattleFXBloodGen);
        }
    }
    else if (player.skill == "SNAP")
    {
        n = 6;
        n += ceil(n * _buffFactor);
        m = rand(1, 100);
        
        if (m < ((target.size * 15) + ceil(target.evd / 10)))
            n = 0;
        
        if (n == 0)
        {
            scrSfx(soundAttackMiss, 60);
            str1 = scrStringVal("battle_resist_snap", scr12_EnemyGetName(target.name));
        }
        else
        {
            scrSfx(soundLowerStat, 60);
            obj = instance_create(target.x + (target.sprite_width / 2), target.y, o12_BattleFXBloodGen);
            obj.genUp = false;
            target.atk = scrSafeSub(target.atk, n);
            str1 = scrStringVal("battle_attack_lowered", scr12_EnemyGetName(target.name));
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "EXECUTE")
    {
        if ((target.hpMax - (100 * player.perkSPIRIT)) < 300)
            n = 1;
        else
            n = rand(1, floor((target.hpMax - (100 * player.perkSPIRIT)) / 200));
        
        if (n == 1)
        {
            scrSfx(soundAttackSkill, 60);
            target.hp = 0;
            target.shakeCount = 40;
            obj = instance_create(target.x - 32, target.y, o12_BattleFXDeath);
            str1 = scrStringVal("battle_killed", scr12_EnemyGetName(target.name));
        }
        else
        {
            scrSfx(soundAttackMiss, 60);
            str1 = scrStringVal("battle_deflects", scr12_EnemyGetName(target.name));
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "GUST" || player.skill == "FLURRY" || player.skill == "MULTHIT")
    {
        scrSfx(soundAttackSkill, 60);
        
        if (player.skill == "GUST")
        {
            for (var i = 0; i < 8; i++)
            {
                instance_create(_xview, _yview + (i * 27), o12_BattleFXGust);
                instance_create(_xview - 64, _yview + (i * 27), o12_BattleFXGust);
                instance_create(_xview - 128, _yview + (i * 27), o12_BattleFXGust);
            }
        }
        else if (player.skill == "FLURRY")
        {
            for (var i = 0; i < 8; i++)
            {
                instance_create(_xview, _yview + (i * 27), o12_BattleFXFlurry);
                instance_create(_xview - 64, _yview + (i * 27), o12_BattleFXFlurry);
                instance_create(_xview - 128, _yview + (i * 27), o12_BattleFXFlurry);
            }
        }
        else if (player.skill == "MULTHIT")
        {
            with (o12_battleEnemy)
                instance_create(x, y + (sprite_height / 2), o12_BattleFXMulti);
        }
        
        for (var i = 0; i < 8; i++)
        {
            if (enemies[i] != -4)
            {
                if (player.skill == "GUST")
                {
                    n = rand(20, 40);
                }
                else if (player.skill == "FLURRY")
                {
                    n = rand(80, 160);
                    n -= enemies[i].def;
                }
                else if (player.skill == "MULTHIT")
                {
                    n = rand(30, 60);
                    n -= enemies[i].def;
                }
                
                n = max(n, 1);
                n += ceil(n * _buffFactor);
                damage = n;
                enemies[i].hp = scrSafeSub(enemies[i].hp, damage);
                enemies[i].shakeCount = 10;
                obj = instance_create(enemies[i].x + rand(0, 32), enemies[i].y + rand(0, 64), o12_FXdelay);
                obj.type = 1;
                
                if (player.skill == "MULTHIT")
                    obj.alarm[0] = 60;
                
                obj = instance_create(enemies[i].x + rand(0, 32), enemies[i].y + rand(0, 64), o12_FXdelay);
                obj.val = damage;
                
                if (player.skill == "MULTHIT")
                    obj.alarm[0] = 60;
            }
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
        str1 = scrString("battle_enemies_damaged");
    }
    else if (player.skill == "SQUEEZE" || player.skill == "BREAK")
    {
        if (player.skill == "BREAK")
        {
            n = floor(player.atk * 1.5) - target.def;
            n = max(n, 1);
            n += ceil(n * _buffFactor);
            m = rand(1, 100);
            
            if (m < (target.evd + floor(target.def / 2) + floor(target.hp / 1000)))
                n = 0;
            
            damage = n;
            
            if (damage == 0)
            {
                scrSfx(soundAttackMiss, 60);
                str1 = scrStringVal("battle_enemy_evades", scr12_EnemyGetName(target.name));
            }
            else
            {
                scrSfx(soundAttackStun, 60);
                target.hp = scrSafeSub(target.hp, damage);
                target.stunned = true;
                target.shakeCount = 40;
                str1 = scrStringVal("battle_takes_damage_stun", scr12_EnemyGetName(target.name));
                obj = instance_create(target.x + rand(0, 32), target.y + rand(0, 64), o12_BattleFXPow);
                
                with (obj)
                {
                    sprite_index = s12_BattleFXBreak;
                    image_speed = 0.25;
                }
                
                obj = instance_create(target.x + rand(0, 32), target.y + rand(0, 64), o12_battleDamage);
                obj.val = damage;
            }
        }
        else
        {
            m = rand(1, 100);
            m += (5 * player.perkSPIRIT);
            
            if (m < ((target.size * 15) + ceil(target.hp / 500)))
            {
                scrSfx(soundAttackMiss, 60);
                str1 = scrStringVal("battle_resists_squeeze", scr12_EnemyGetName(target.name));
            }
            else
            {
                scrSfx(soundAttackStun, 60);
                obj = instance_create(target.x + (target.sprite_width / 2), target.y + (target.sprite_height / 2), o12_BattleFXPow);
                
                with (obj)
                {
                    sprite_index = s12_BattleFXSqueeze;
                    image_speed = 0.2;
                }
                
                str1 = scrStringVal("battle_tied_up", scr12_EnemyGetName(target.name));
                target.stunned = true;
                target.shakeCount = 40;
            }
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "BRIBE")
    {
        n = target.hp * 4;
        
        if (o12__Game.teeth >= n && scr12_SkillCheckTarget("BRIBE", target.name))
        {
            scrSfx(soundShopBuy, 60);
            str1 = scrStringVal("battle_accepts_bribe", scr12_EnemyGetName(target.name), n);
            o12__Game.battleXP -= target.xp;
            o12__Game.battleTeeth -= target.teeth;
            target.hp = 0;
            target.shakeCount = 10;
            o12__Game.teeth -= n;
        }
        else
        {
            str1 = scrStringVal("battle_refuses_bribe", scr12_EnemyGetName(target.name));
        }
    }
    else if (player.skill == "PILFER")
    {
        str1 = scrStringVal("battle_steal_attempt", player.name, scr12_EnemyGetName(target.name));
        
        if (target.item1 == "" && target.item2 == "")
        {
            scrSfx(soundAttackMiss, 60);
            str2 = scrString("battle_steal_nothing");
        }
        else if (rand(1, floor(target.xp / 3)) < (player.level * 3))
        {
            n = rand(1, 5);
            
            if (n == 1)
            {
                if (string_char_at(target.item2, 1) == o12__Game.MONEY_SYMBOL)
                {
                    target.item2 = string_delete(target.item2, 1, 1);
                    scr12_TeethGet(real(target.item2), true);
                    str2 = scrStringVal("battle_steal_money", scr12_ItemGetName(target.item2));
                    target.item1 = "";
                    target.item2 = "";
                }
                else if (scr12_InvAdd(target.item2))
                {
                    scrSfx(soundGetItem, 60);
                    str2 = scrStringVal("battle_steal_item", scr12_ItemGetName(target.item2));
                    target.item1 = "";
                    target.item2 = "";
                }
                else
                {
                    scrSfx(soundAttackMiss, 60);
                    str2 = scrString("use_skill_inv_full");
                }
            }
            else if (string_char_at(target.item1, 1) == o12__Game.MONEY_SYMBOL)
            {
                target.item1 = string_delete(target.item1, 1, 1);
                scr12_TeethGet(real(target.item1), true);
                str2 = scrStringVal("battle_steal_money", scr12_ItemGetName(target.item1));
                target.item1 = "";
                target.item2 = "";
            }
            else if (scr12_InvAdd(target.item1))
            {
                scrSfx(soundGetItem, 60);
                str2 = scrStringVal("battle_steal_item", scr12_ItemGetName(target.item1));
                target.item1 = "";
                target.item2 = "";
            }
            else
            {
                scrSfx(soundAttackMiss, 60);
                str2 = scrString("use_skill_inv_full");
            }
        }
        else
        {
            scrSfx(soundAttackMiss, 60);
            str2 = scrString("battle_steal_fail");
        }
        
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    else if (player.skill == "STUDY")
    {
        skillTemp = "";
        m = 0;
        
        if (target.name == "ALP" || target.name == "BIG ALP" || target.name == "W.ALP")
        {
            skillTemp = "MINE";
            
            if (target.name == "ALP" && rand(1, 5) == 1)
                m = 1;
            else if (target.name == "BIG ALP" && rand(1, 1) == 1)
                m = 1;
            else if (target.name == "W.ALP" && rand(1, 3) == 1)
                m = 1;
            else
                m = 2;
        }
        else if (target.name == "ROBBER" || target.name == "BANDIT" || target.name == "OUTLAW" || target.name == "BAD BETTY" || target.name == "HYENA JOE")
        {
            skillTemp = "PILFER";
            
            if (target.name == "ROBBER" && rand(1, 5) == 1)
                m = 1;
            else if (target.name == "BANDIT" && rand(1, 4) == 1)
                m = 1;
            else if (target.name == "OUTLAW" && rand(1, 3) == 1)
                m = 1;
            else if (target.name == "BAD BETTY" && rand(1, 1) == 1)
                m = 1;
            else if (target.name == "HYENA JOE" && rand(1, 1) == 1)
                m = 1;
            else
                m = 2;
        }
        else if (target.name == "RATTLER" || target.name == "CENTIPEDE" || target.name == "D.CAPTAIN" || target.name == "COTONMOUTH" || target.name == "ALLIGATOR" || target.name == "MAMBA")
        {
            skillTemp = "STRIKE";
            
            if (target.name == "RATTLER" && rand(1, 10) == 1)
                m = 1;
            else if (target.name == "CENTIPEDE" && rand(1, 4) == 1)
                m = 1;
            else if (target.name == "D.CAPTAIN" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "COTONMOUTH" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "ALLIGATOR" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "MAMBA" && rand(1, 1) == 1)
                m = 1;
            else
                m = 2;
        }
        else if (target.name == "KNOCKER" || target.name == "HELLHOUND" || target.name == "LASHER" || target.name == "SHAPESHIFT" || target.name == "THUNDERBIRD" || target.name == "DARK MONK")
        {
            skillTemp = "MULTHIT";
            
            if (target.name == "KNOCKER" && rand(1, 10) == 1)
                m = 1;
            else if (target.name == "HELLHOUND" && rand(1, 3) == 1)
                m = 1;
            else if (target.name == "LASHER" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "SHAPESHIFT" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "THUNDERBIRD" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "VIOLATOR" && rand(1, 1) == 1)
                m = 1;
            else if (target.name == "DARK MONK" && rand(1, 1) == 1)
                m = 1;
            else
                m = 2;
        }
        else if (target.name == "IMPLING" || target.name == "DEMONOID" || target.name == "SKINWALKER" || target.name == "WAR")
        {
            skillTemp = "BERSERK";
            
            if (target.name == "IMPLING" && rand(1, 10) == 1)
                m = 1;
            else if (target.name == "DEMONOID" && rand(1, 4) == 1)
                m = 1;
            else if (target.name == "SKINWALKER" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "WAR" && rand(1, 1) == 1)
                m = 1;
            else
                m = 2;
        }
        else if (target.name == "FORSAKEN" || target.name == "STONEFIST" || target.name == "DEATHSLAB" || target.name == "SKELEPEDE" || target.name == "BLIGHTED")
        {
            skillTemp = "HARDEN";
            
            if (target.name == "FORSAKEN" && rand(1, 10) == 1)
                m = 1;
            else if (target.name == "STONEFIST" && rand(1, 5) == 1)
                m = 1;
            else if (target.name == "DEATHSLAB" && rand(1, 4) == 1)
                m = 1;
            else if (target.name == "SKELEPEDE" && rand(1, 3) == 1)
                m = 1;
            else if (target.name == "BLIGHTED" && rand(1, 3) == 1)
                m = 1;
            else
                m = 2;
        }
        else if (target.name == "BAT" || target.name == "VAMP BAT" || target.name == "CABRA" || target.name == "FAMINE")
        {
            skillTemp = "LEECH";
            
            if (target.name == "BAT" && rand(1, 10) == 1)
                m = 1;
            else if (target.name == "VAMP BAT" && rand(1, 5) == 1)
                m = 1;
            else if (target.name == "CABRA" && rand(1, 4) == 1)
                m = 1;
            else if (target.name == "FAMINE" && rand(1, 1) == 1)
                m = 1;
            else
                m = 2;
        }
        else if (target.name == "GHOST" || target.name == "JUMP BEAN" || target.name == "SHADOW")
        {
            skillTemp = "CONCEAL";
            
            if (target.name == "GHOST" && rand(1, 5) == 1)
                m = 1;
            else if (target.name == "JUMP BEAN" && rand(1, 4) == 1)
                m = 1;
            else if (target.name == "SHADOW" && rand(1, 3) == 1)
                m = 1;
            else
                m = 2;
        }
        else if (target.name == "WARDEN" || target.name == "D.CAVALRY" || target.name == "HANGMAN" || target.name == "BISONMAN" || target.name == "BEHANDLER" || target.name == "PALE RIDER")
        {
            skillTemp = "BREAK";
            
            if (target.name == "WARDEN" && rand(1, 10) == 1)
                m = 1;
            else if (target.name == "D.CAVALRY" && rand(1, 6) == 1)
                m = 1;
            else if (target.name == "HANGMAN" && rand(1, 4) == 1)
                m = 1;
            else if (target.name == "BISONMAN" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "BEHANDLER" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "PALE RIDER" && rand(1, 1) == 1)
                m = 1;
            else
                m = 2;
        }
        else if (target.name == "HANGMAN" || target.name == "DEATHBISON" || target.name == "DEATH")
        {
            skillTemp = "EXECUTE";
            
            if (target.name == "HANGMAN" && rand(1, 4) == 1)
                m = 1;
            else if (target.name == "DEATHBISON" && rand(1, 2) == 1)
                m = 1;
            else if (target.name == "DEATH" && rand(1, 1) == 1)
                m = 1;
            else
                m = 2;
        }
        
        if (scr12_SkillHas(skillTemp, currPlayer))
        {
            scrSfx(soundAttackMiss, 60);
            str2 = scrString("battle_study_nothing");
        }
        else if (m == 1)
        {
            scrSfx(soundLearnSkill, 60);
            str2 = scrStringVal("battle_study_learns", skillTemp);
            scr12_SkillAdd(skillTemp, currPlayer, true);
        }
        else if (m == 2)
        {
            scrSfx(soundAttackMiss, 60);
            str2 = scrString("battle_study_fail");
        }
        else
        {
            scrSfx(soundAttackMiss, 60);
            str2 = scrString("battle_study_nothing");
        }
        
        str1 = scrStringVal("battle_study_attempt", player.name, scr12_EnemyGetName(target.name));
        player.sp -= scr12_SkillGetCost(player.skill);
    }
    
    if (player.skill == "GUST" || player.skill == "GALLOP" || player.skill == "REGEN" || player.skill == "2STEP" || player.skill == "WALTZ" || player.skill == "CHACHA" || player.skill == "TANGO" || player.skill == "FOCUS" || player.skill == "MULTHIT" || player.skill == "FLURRY" || player.skill == "BERSERK" || player.skill == "PROTECT" || player.skill == "HARDEN" || player.skill == "CONCEAL")
    {
        scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_uses", player.name, scr12_SkillGetName(player.skill)), str1, "");
    }
    else if (player.skill == "STUDY" || player.skill == "PILFER")
    {
        scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, str1, str2, "");
    }
    else
    {
        if (player.skill == "LEECH" || player.skill == "FANG" || player.skill == "CRUSH" || player.skill == "KICK" || player.skill == "STRIKE" || player.skill == "SQUEEZE" || player.skill == "BREAK")
        {
            if (target.hp < 1)
                str1 = scrStringVal("battle_enemy_dies", scr12_EnemyGetName(target.name));
        }
        
        var _targetName = target.name;
        
        if (_enemyTarget)
            _targetName = scr12_EnemyGetName(target.name);
        
        if (global.language == global.LANG_JAPANESE)
            scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_uses_on", player.name, _targetName, scr12_SkillGetName(player.skill)), str1, "");
        else
            scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_uses_on", player.name, scr12_SkillGetName(player.skill), _targetName), str1, "");
    }
}
