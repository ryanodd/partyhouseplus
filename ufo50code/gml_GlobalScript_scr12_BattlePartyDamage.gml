function scr12_BattlePartyDamage()
{
    var _player = party[currPlayer];
    
    if (miscCount < maxShots)
    {
        if (miscCount2 > 0)
        {
            miscCount2 -= 1;
        }
        else
        {
            damage = 0;
            
            if (miscCount > 0)
            {
                var _enemyX = enemy.x + randSpace(128);
                var _enemyY = enemy.y + randSpace(128);
                enemy = instance_nearest(_enemyX, _enemyY, o12_battleEnemy);
            }
            
            if (shots[miscCount] > 0)
            {
                n = 0;
                var _weaponType = "NONE";
                
                if (_player.rightHand != "" && _player.leftHand != "")
                {
                    if (shots[miscCount] < (maxShots - shotsLeft))
                    {
                        _weaponType = scr12_ItemCheckType(_player.rightHand);
                        n = _player.atk + scr12_ItemGetVal(_player.rightHand, 0);
                    }
                    else
                    {
                        _weaponType = scr12_ItemCheckType(_player.leftHand);
                        n = _player.atk + scr12_ItemGetVal(_player.leftHand, 0);
                    }
                }
                else
                {
                    if (_player.rightHand != "")
                        _weaponType = scr12_ItemCheckType(_player.rightHand);
                    else
                        _weaponType = scr12_ItemCheckType(_player.leftHand);
                    
                    n = _player.atk + scr12_ItemStatBonus(currPlayer, ITEM_STAT_WEAPON);
                }
                
                var _sound = -1;
                var _dMod = 0;
                
                switch (_weaponType)
                {
                    case "PISTOL":
                        _sound = soundAttackPistol;
                        _dMod = _player.perkPISTOL - 1;
                        break;
                    
                    case "SHOTGUN":
                        _sound = soundAttackShotgun;
                        _dMod = _player.perkSHOTGUN - 1;
                        break;
                    
                    case "RIFLE":
                        _sound = soundAttackRifle;
                        _dMod = _player.perkRIFLE - 1;
                        break;
                    
                    case "HEAVY":
                        _sound = soundAttackHeavy;
                        _dMod = _player.perkHEAVY - 1;
                        break;
                    
                    case "BOW":
                        _sound = soundAttackBow;
                        break;
                    
                    case "KNIFE":
                        _sound = soundAttackKnife;
                        _dMod = _player.perkMELEE;
                        break;
                    
                    default:
                        if (_player.perkDOG >= 1)
                            _sound = soundAttackDog;
                        else
                            _sound = soundAttackMelee;
                        
                        _dMod = _player.perkMELEE;
                        break;
                }
                
                _dMod = max(0, _dMod);
                n += ceil(n * 0.5 * _dMod);
                n -= (n * 0.1 * miscCount);
                n = ceil(n);
                n = rand(n, ceil(n * 1.2));
                
                if (shots[miscCount] == 2)
                    n -= ceil(enemy.def / 2);
                else
                    n -= enemy.def;
                
                n = max(n, 1);
                m = rand(1, 100);
                
                if (shots[miscCount] == 2)
                    m = rand(1, 200);
                
                if (m < enemy.evd && shots[miscCount] != 2)
                    n = 0;
                
                if (shots[miscCount] == 2)
                {
                    if (m < enemy.evd)
                    {
                    }
                    else
                    {
                        n = floor(n * 1.5);
                    }
                }
                
                damage = n;
                var obj = instance_create(enemy.x + rand(0, 32), enemy.y + rand(0, 64), o12_BattleFXPow);
                obj = instance_create(enemy.x + rand(0, 32), enemy.y + rand(0, 64), o12_battleDamage);
                obj.val = damage;
                
                if (damage > 0)
                {
                    scrSfx(_sound, 60);
                    enemy.shakeCount = 10;
                }
            }
            
            enemy.hp = scrSafeSub(enemy.hp, damage);
            damageTotal += damage;
            
            if (scr12_ItemCheckType(_player.rightHand) == "SHOTGUN")
            {
                var _x = enemy.x + (enemy.sprite_width * 0.5);
                var _y = enemy.y + (enemy.sprite_height * 0.5);
                var obj = instance_create(_x - rand(4, 48), _y - rand(4, 48), o12_battleShotSpray);
                obj.damage = max(1, floor(rand(0, damage)));
                obj = instance_create(_x + rand(4, 48), _y - rand(4, 48), o12_battleShotSpray);
                obj.damage = max(1, floor(rand(0, damage)));
                obj = instance_create(_x - rand(4, 48), _y + rand(4, 48), o12_battleShotSpray);
                obj.damage = max(1, floor(rand(0, damage)));
                obj = instance_create(_x + rand(4, 48), _y + rand(4, 48), o12_battleShotSpray);
                obj.damage = max(1, floor(rand(0, damage)));
            }
            
            miscCount += 1;
            miscCount2 = 10;
        }
    }
    else
    {
        _player.moved = true;
        
        if (_player.rightHand == "c MUSKET" || scr12_ItemCheckType(_player.rightHand) == "HEAVY")
            battleParty[currPlayer].reload = true;
        
        if (damageTotal == 0)
        {
            scrSfx(soundAttackMiss, 60);
            var _evadeAttack = false;
            
            for (var i = 0; i < 12; i++)
            {
                if (shots[i] > 0)
                {
                    _evadeAttack = true;
                    break;
                }
            }
            
            if (_evadeAttack)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_enemy_evades", scr12_EnemyGetName(enemy.name)), "", "");
            else
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_player_missed", _player.name, scr12_EnemyGetName(enemy.name)), "", "");
        }
        else if (maxShots > 1 || scr12_ItemCheckType(_player.rightHand) == "SHOTGUN")
        {
            scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_player_attacks", _player.name, damageTotal), "", "");
        }
        else if (enemy.hp == 0)
        {
            if (global.language == global.LANG_FRENCH)
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_player_hits", _player.name, damageTotal, scr12_EnemyGetName(enemy.name)), scrStringVal("battle_enemy_dies", scr12_EnemyGetName(enemy.name)), "");
            else
                scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_player_hits", _player.name, scr12_EnemyGetName(enemy.name), damageTotal), scrStringVal("battle_enemy_dies", scr12_EnemyGetName(enemy.name)), "");
        }
        else if (global.language == global.LANG_FRENCH)
        {
            scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_player_hits", _player.name, damageTotal, scr12_EnemyGetName(enemy.name)), scrStringVal("battle_shrieks", scr12_EnemyGetName(enemy.name)), "");
        }
        else
        {
            scrDrawTextBoxOpenedEx(0, 160, 0, 48, -150, scrStringVal("battle_player_hits", _player.name, scr12_EnemyGetName(enemy.name), damageTotal), scrStringVal("battle_shrieks", scr12_EnemyGetName(enemy.name)), "");
        }
        
        substate = GAMESTATE_BATTLE_WAIT_FOR_TEXT_BOX_TO_DISAPPEAR;
        scr12_BattleEnemiesDied();
    }
}
