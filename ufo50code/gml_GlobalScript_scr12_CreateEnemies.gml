function scr12_CreateEnemies(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    a = rand(arg1, arg2);
    b = rand(arg4, arg5);
    c = rand(arg7, arg8);
    m = a + b + c;
    ab = a;
    mStart = 0;
    var _enemyType = arg0;
    var _smallEnemies = true;
    var _smallStart = 0;
    
    if (arg0 == "THUNDERBIRD")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("THUNDERBIRD", 3, 7, 2000, 0, 1600, 101, 28, 35, 55, 0);
        enemy.spNum = 2;
        enemy.spName[0] = "WHIRLWIND";
        enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
        enemy.spName[1] = "SCREECH";
        enemy.spEffect[1] = ENEMY_SP_PARALYZE;
        _smallEnemies = false;
    }
    else if (arg0 == "BISONMAN")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("BISONMAN", 3, 8, 1800, 1800, 720, 80, 40, 25, 40, 0);
        enemy.spNum = 1;
        enemy.spName[0] = "HEADBUTT";
        enemy.spEffect[0] = ENEMY_SP_PARALYZE;
        enemy.item1 = o12__Game.MONEY_SYMBOL + string(rand(100, 500));
        enemy.item2 = "COFFEE";
        _smallEnemies = false;
    }
    else if (arg0 == "BISONLORD")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("BISONLORD", 3, 9, 2800, 2800, 880, 140, 44, 30, 45, 0);
        enemy.spNum = 1;
        enemy.spChance = 60;
        enemy.spName[0] = "FLEX";
        enemy.spEffect[0] = ENEMY_SP_RAISE_SELF_ATK;
        _smallEnemies = false;
    }
    else if (arg0 == "DEATHBISON")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("DEATHBISON", 3, 10, 10000, 10000, 3100, 210, 48, 35, 75, 0);
        enemy.spNum = 1;
        enemy.numShots = 4;
        enemy.spName[0] = "STRANGLE";
        enemy.spEffect[0] = ENEMY_SP_INSTANT_DEATH;
        _smallEnemies = false;
        enemy.item1 = "DIAMOND";
        enemy.item2 = "ABYSSIDIAN";
    }
    else if (arg0 == "SCORIA WORM")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("SCORIA WORM", 3, 0, 4000, 3200, 3000, 170, 8, 12, 48, 0);
        enemy.spNum = 4;
        enemy.spName[0] = "SPLASH";
        enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
        enemy.spName[1] = "SCREAM";
        enemy.spEffect[1] = ENEMY_SP_LOWER_DEF;
        enemy.spName[2] = "SUBMERGE";
        enemy.spEffect[2] = ENEMY_SP_HEAL_SELF;
        enemy.spName[3] = "THRASH";
        enemy.spEffect[3] = ENEMY_SP_RAISE_SELF_ATK;
        _smallEnemies = false;
    }
    else if (arg0 == "MESCALITA")
    {
        enemy = instance_create(viewxRight - 40 - 32, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("MESCALITA", 2, 3, 6000, 0, 1800, 100, 13, 10, 30, 0);
        enemy.spNum = 4;
        enemy.spChance = 100;
        enemy.spName[0] = "WHISPER";
        enemy.spEffect[0] = ENEMY_SP_CONFUSE;
        enemy.spName[1] = "KISS";
        enemy.spEffect[1] = ENEMY_SP_LOWER_DEF;
        enemy.spName[2] = "WHISTLE";
        enemy.spEffect[2] = ENEMY_SP_RAISE_ALLY_ATK;
        enemy.spName[3] = "BREATH";
        enemy.spEffect[3] = ENEMY_SP_PARTY_POISON;
        enemy.item1 = "P.PEAR";
        enemy.item2 = "P.PEAR";
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("R. HAND", 1, 4, 0, 0, 700, 70, 40, 20, 77, 1);
        enemy.spNum = 2;
        enemy.spChance = 50;
        enemy.spName[0] = "SQUEEZE";
        enemy.spEffect[0] = ENEMY_SP_PARALYZE;
        enemy.spName[1] = "WAVE";
        enemy.spEffect[1] = ENEMY_SP_HEAL_ALLY;
        enemy.item1 = "P.PEAR";
        enemy.item2 = "P.PEAR";
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24 + 64, o12_battleEnemy);
        scr12_CreateEnemy("L. HAND", 1, 5, 0, 0, 400, 140, 27, 20, 50, 2);
        enemy.spNum = 2;
        enemy.spChance = 30;
        enemy.spName[0] = "BIGSLAP";
        enemy.spEffect[0] = ENEMY_SP_CRIT;
        enemy.spName[1] = "SNAP";
        enemy.spEffect[1] = ENEMY_SP_INSTANT_DEATH;
        enemy.item1 = "P.PEAR";
        enemy.item2 = "P.PEAR";
        _smallEnemies = false;
    }
    else if (arg0 == "PESTILENCE")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("PESTILENCE", 3, 1, 3256, 1300, 2600, 130, 20, 45, 65, 0);
        enemy.spNum = 2;
        enemy.spChance = 50;
        enemy.spName[0] = "SPIT";
        enemy.spEffect[0] = ENEMY_SP_POISON;
        enemy.spName[1] = "SNEEZE";
        enemy.spEffect[1] = ENEMY_SP_PARTY_POISON;
        enemy.spName[2] = "FLIES";
        enemy.spEffect[2] = ENEMY_SP_PARTY_DAMAGE;
        _smallEnemies = false;
    }
    else if (arg0 == "WAR")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("WAR", 3, 2, 2907, 8100, 3500, 118, 36, 20, 48, 0);
        enemy.numShots = 3;
        enemy.spNum = 2;
        enemy.spChance = 40;
        enemy.spName[0] = "WAR CRY";
        enemy.spEffect[0] = ENEMY_SP_RAISE_SELF_ATK;
        enemy.spName[1] = "BLITZ";
        enemy.spEffect[1] = ENEMY_SP_CRIT;
        enemy.item1 = "d MITRAIL";
        enemy.item2 = "d BLITZER";
        _smallEnemies = false;
    }
    else if (arg0 == "FAMINE")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("FAMINE", 3, 3, 4250, 0, 4000, 139, 16, 60, 65, 0);
        enemy.spNum = 2;
        enemy.spChance = 66;
        enemy.spName[0] = "PARASITE";
        enemy.spEffect[0] = ENEMY_SP_LEECH;
        enemy.spName[1] = "HUNGER";
        enemy.spEffect[1] = ENEMY_SP_LOWER_DEF;
        enemy.item1 = "HERBHALF";
        enemy.item2 = "OINTHALF";
        _smallEnemies = false;
    }
    else if (arg0 == "DEATH")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("DEATH", 3, 4, 8000, 1800, 6000, 192, 20, 31, 52, 0);
        enemy.spNum = 2;
        enemy.spChance = 40;
        enemy.spName[0] = "FEAR";
        enemy.spEffect[0] = ENEMY_SP_PARALYZE;
        enemy.spName[1] = "HARVEST";
        enemy.spEffect[1] = ENEMY_SP_INSTANT_DEATH;
        enemy.item1 = "DIAMOND";
        enemy.item2 = "ABYSSIDIAN";
        _smallEnemies = false;
    }
    else if (arg0 == "VILENTCUBE")
    {
        enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("VILENTCUBE", 3, 11, 80000, 80000, 10000, 200, 60, 50, 99, 0);
        enemy.spNum = 4;
        enemy.numShots = 8;
        enemy.spName[0] = "ANALYZE";
        enemy.spEffect[0] = ENEMY_SP_LOWER_DEF;
        enemy.spName[1] = "RECONFIG";
        enemy.spEffect[1] = ENEMY_SP_RAISE_SELF_ATK;
        enemy.spName[2] = "DEFRAG";
        enemy.spEffect[2] = ENEMY_SP_RAISE_SELF_DEF;
        enemy.spName[3] = "DELETE";
        enemy.spEffect[3] = ENEMY_SP_INSTANT_DEATH;
        enemy.item1 = o12__Game.MONEY_SYMBOL + "1234";
        enemy.item2 = o12__Game.MONEY_SYMBOL + "5678";
        _smallEnemies = false;
    }
    else if (arg0 == "DARK LORD")
    {
        enemy = instance_create((viewxRight - 40 - 32 - 64) + 4, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("DARK LORD", 3, 5, 0, 0, 2222, 130, 31, 60, 42, 0);
        enemy.spNum = 4;
        enemy.spChance = 60;
        enemy.numShots = 2;
        enemy.spName[0] = "SCALES";
        enemy.spEffect[0] = ENEMY_SP_BLIND;
        enemy.spName[1] = "TEMPT";
        enemy.spEffect[1] = ENEMY_SP_LOWER_DEF;
        enemy.spName[2] = "SIPHON";
        enemy.spEffect[2] = ENEMY_SP_LEECH;
        enemy.spName[3] = "RAKE";
        enemy.spEffect[3] = ENEMY_SP_POISON;
        _smallEnemies = false;
        enemy.item1 = "COFFEE";
        enemy.item2 = "COFFEE";
        enemy = instance_create((viewxRight - 40 - 32 - 128) + 4, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("FALLEN", 1, 16, 999, 1666, 390, 176, 26, 32, 60, 1);
        enemy.item1 = o12__Game.MONEY_SYMBOL + string(rand(100, 500));
        enemy.item2 = "FEATHER";
        enemy = instance_create((viewxRight - 40 - 32 - 128) + 4, viewy + 24 + 64, o12_battleEnemy);
        scr12_CreateEnemy("FALLEN", 1, 16, 999, 1666, 390, 176, 26, 32, 60, 2);
        enemy.item1 = o12__Game.MONEY_SYMBOL + string(rand(100, 500));
        enemy.item2 = "FEATHER";
    }
    else if (arg0 == "BIGGAN")
    {
        enemy = instance_create((viewxRight - 40 - 32 - 64) + 4, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("BIGGAN", 3, 6, 0, 0, 16000, 320, 56, 45, 60, 0);
        enemy.spNum = 3;
        enemy.spChance = 35;
        enemy.spName[0] = "PUNISH";
        enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
        enemy.spName[1] = "WRATH";
        enemy.spEffect[1] = ENEMY_SP_INSTANT_DEATH;
        enemy.spName[2] = "BLESS";
        enemy.spEffect[2] = ENEMY_SP_HEAL_ALLY;
        enemy.item1 = "HOLYWATER";
        enemy.item2 = "HOLYWATER";
        enemy = instance_create((viewxRight - 40 - 32 - 64 - 128) + 4, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("MALUS", 3, 5, 0, 0, 6666, 130, 31, 60, 42, 1);
        enemy.spNum = 4;
        enemy.spChance = 60;
        enemy.numShots = 2;
        enemy.spName[0] = "SCALES";
        enemy.spEffect[0] = ENEMY_SP_BLIND;
        enemy.spName[1] = "TEMPT";
        enemy.spEffect[1] = ENEMY_SP_LOWER_DEF;
        enemy.spName[2] = "SIPHON";
        enemy.spEffect[2] = ENEMY_SP_LEECH;
        enemy.spName[3] = "RAKE";
        enemy.spEffect[3] = ENEMY_SP_POISON;
        _smallEnemies = false;
        enemy.item1 = "COFFEE";
        enemy.item2 = "COFFEE";
    }
    else if (arg0 == "TEST")
    {
        enemy = instance_create(viewxRight - 40 - 32, viewy + 24, o12_battleEnemy);
        scr12_CreateEnemy("BIG ALP", 1, 0, 1000, 1000, 1, 1, 1, 1, 1, 0);
    }
    else if (_enemyType == "KNOCKER" || _enemyType == "BIG ALP" || _enemyType == "XAFAN" || _enemyType == "GOBBLER" || _enemyType == "RATTLER" || _enemyType == "HELLHOUND" || _enemyType == "TARANTULA" || _enemyType == "WARDEN" || _enemyType == "LASHER" || _enemyType == "SKUNK APE" || _enemyType == "STONEFIST" || _enemyType == "HYENA JOE" || _enemyType == "CABRA" || _enemyType == "DARK RIDER" || _enemyType == "D.CAPTAIN" || _enemyType == "D.SOLDIER" || _enemyType == "BAD BETTY" || _enemyType == "SHAPESHIFT" || _enemyType == "CENTIPEDE" || _enemyType == "SKELEPEDE" || _enemyType == "BARGEST" || _enemyType == "GREENTEETH" || _enemyType == "GIANT MOTH" || _enemyType == "HAWK MOTH" || _enemyType == "COTONMOUTH" || _enemyType == "DEATHSLAB" || _enemyType == "ALLIGATOR" || _enemyType == "PALE RIDER" || _enemyType == "HELLCANNON" || _enemyType == "FALLEN" || _enemyType == "MAMBA" || _enemyType == "BEHANDLER" || _enemyType == "INFERNAL" || _enemyType == "D.ELITE" || _enemyType == "D.CAVALRY" || _enemyType == "WARHOUND" || _enemyType == "RECLUSE" || _enemyType == "VIOLATOR" || _enemyType == "DARK MONK")
    {
        if (b > 0)
        {
            mStart = a;
            
            if (a == 1 || a == 2)
                _smallStart = 64;
            else if (a > 2)
                _smallStart = 128;
            
            _smallEnemies = true;
            
            if (arg3 == "KNOCKER" || arg3 == "BIG ALP" || arg3 == "XAFAN" || arg3 == "GOBBLER" || arg3 == "RATTLER" || arg3 == "HELLHOUND" || arg3 == "TARANTULA" || arg3 == "WARDEN" || arg3 == "LASHER" || arg3 == "SKUNK APE" || arg3 == "STONEFIST" || arg3 == "HYENA JOE" || arg3 == "CABRA" || arg3 == "DARK RIDER" || arg3 == "D.CAPTAIN" || arg3 == "D.SOLDIER" || arg3 == "BAD BETTY" || arg3 == "SHAPESHIFT" || arg3 == "CENTIPEDE" || arg3 == "SKELEPEDE" || arg3 == "BARGEST" || arg3 == "GREENTEETH" || arg3 == "GIANT MOTH" || arg3 == "HAWK MOTH" || arg3 == "COTONMOUTH" || arg3 == "DEATHSLAB" || arg3 == "ALLIGATOR" || arg3 == "PALE RIDER" || arg3 == "HELLCANNON" || arg3 == "FALLEN" || arg3 == "MAMBA" || arg3 == "BEHANDLER" || arg3 == "INFERNAL" || arg3 == "D.ELITE" || arg3 == "D.CAVALRY" || arg3 == "WARHOUND" || arg3 == "RECLUSE" || arg3 == "VIOLATOR" || arg3 == "DARK MONK")
            {
                ab = a + b;
                _smallEnemies = false;
            }
        }
        else
        {
            _smallEnemies = false;
        }
        
        for (i = 0; i < ab; i++)
        {
            if (ab > a && i == a)
                _enemyType = arg3;
            
            if (i == 0)
                enemy = instance_create(viewxRight - 40 - 32, viewy + 24, o12_battleEnemy);
            else if (i == 1)
                enemy = instance_create(viewxRight - 40 - 32, viewy + 24 + 64, o12_battleEnemy);
            else if (i == 2)
                enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24, o12_battleEnemy);
            else if (i == 3)
                enemy = instance_create(viewxRight - 40 - 32 - 64, viewy + 24 + 64, o12_battleEnemy);
            else if (i == 4)
                enemy = instance_create(viewxRight - 40 - 32 - 128, viewy + 24, o12_battleEnemy);
            else if (i == 5)
                enemy = instance_create(viewxRight - 40 - 32 - 128, viewy + 24 + 64, o12_battleEnemy);
            else if (i == 6)
                enemy = instance_create(viewxRight - 40 - 32 - 128 - 64, viewy + 24, o12_battleEnemy);
            else
                enemy = instance_create(viewxRight - 40 - 32 - 128 - 64, viewy + 24 + 64, o12_battleEnemy);
            
            if (_enemyType == "KNOCKER")
            {
                scr12_CreateEnemy("KNOCKER", 1, 3, 70, 23, 86, 26, 16, 8, rand(20, 30), i);
                enemy.spNum = 1;
                enemy.spName[0] = "CAVE IN";
                enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
                enemy.item1 = "IRON ORE";
                enemy.item2 = "SILVER";
            }
            else if (_enemyType == "BIG ALP")
            {
                scr12_CreateEnemy("BIG ALP", 1, 0, 400, 333, 300, 33, 12, 8, 20, i);
                enemy.spNum = 1;
                enemy.spName[0] = "SLAP";
                enemy.spEffect[0] = ENEMY_SP_CRIT;
                enemy.spName[1] = "HOLLER";
                enemy.spEffect[1] = ENEMY_SP_SUMMON;
                enemy.summonType = "ALP";
                enemy.item1 = "SILVER";
                enemy.item2 = "GOLD";
            }
            else if (_enemyType == "XAFAN")
            {
                scr12_CreateEnemy("XAFAN", 1, 34, 6666, 5, 800, 66, 41, 36, 72, i);
                enemy.spNum = 2;
                enemy.spName[0] = "DUST";
                enemy.spEffect[0] = ENEMY_SP_BLIND;
                enemy.spName[1] = "SPIT";
                enemy.spEffect[1] = ENEMY_SP_POISON;
            }
            else if (_enemyType == "GOBBLER")
            {
                scr12_CreateEnemy("GOBBLER", 1, 22, 1028, 456, 630, 33, 12, 12, 20, i);
                enemy.numShots = 2;
                enemy.item1 = "a PEPPRBOX";
                enemy.item2 = "a PEPPRBOX";
            }
            else if (_enemyType == "RATTLER")
            {
                scr12_CreateEnemy("RATTLER", 1, 6, 187, 187, 200, 27, 12, 16, rand(30, 40), i);
                enemy.spNum = 1;
                enemy.spName[0] = "BITE";
                enemy.spEffect[0] = ENEMY_SP_POISON;
                enemy.item1 = "ANTIDOTE";
                enemy.item2 = "i SNAKE";
            }
            else if (_enemyType == "HELLHOUND")
            {
                scr12_CreateEnemy("HELLHOUND", 1, 7, 366, 116, 260, 56, 9, 24, rand(40, 60), i);
                enemy.spNum = 1;
                enemy.spName[0] = "FLAMES";
                enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
            }
            else if (_enemyType == "TARANTULA")
            {
                scr12_CreateEnemy("TARANTULA", 1, 8, 77, 37, 77, 16, 8, 8, rand(20, 50), i);
                enemy.spNum = 1;
                enemy.spName[0] = "BITE";
                enemy.spEffect[0] = ENEMY_SP_PARALYZE;
            }
            else if (arg0 == "RECLUSE")
            {
                scr12_CreateEnemy("RECLUSE", 1, 31, 1101, 400, 309, 130, 16, 16, rand(30, 40), i);
                enemy.spNum = 2;
                enemy.spName[0] = "BITE";
                enemy.spEffect[0] = ENEMY_SP_PARALYZE;
                enemy.spName[1] = "BITE";
                enemy.spEffect[1] = ENEMY_SP_POISON;
            }
            else if (_enemyType == "WARDEN")
            {
                scr12_CreateEnemy("WARDEN", 1, 25, 186, 200, 150, 36, 16, 8, rand(20, 40), i);
                enemy.spNum = 1;
                enemy.spName[0] = "LASSO";
                enemy.spEffect[0] = ENEMY_SP_PARALYZE;
                enemy.numShots = 2;
                enemy.item1 = "LASSO";
                enemy.item2 = "OINTMENT";
            }
            else if (_enemyType == "LASHER")
            {
                scr12_CreateEnemy("LASHER", 2, 0, 2360, 874, 666, 52, 19, 20, 40, i);
                enemy.spNum = 2;
                enemy.spChance = 50;
                enemy.spName[0] = "LASH";
                enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
                enemy.spName[1] = "FLOG";
                enemy.spEffect[1] = ENEMY_SP_PARALYZE;
            }
            else if (_enemyType == "SKUNK APE")
            {
                scr12_CreateEnemy("SKUNK APE", 1, 10, 318, 120, 280, 50, 20, 8, rand(25, 50), i);
                enemy.spNum = 1;
                enemy.spName[0] = "STENCH";
                enemy.spEffect[0] = ENEMY_SP_LOWER_DEF;
            }
            else if (_enemyType == "STONEFIST")
            {
                scr12_CreateEnemy("STONEFIST", 1, 11, 400, 0, 125, 31, 42, 4, rand(20, 30), i);
                enemy.spNum = 1;
                enemy.spName[0] = "ROCKSLIDE";
                enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
                enemy.item1 = "IRON ORE";
                enemy.item2 = "TOPAZ";
            }
            else if (_enemyType == "HYENA JOE")
            {
                scr12_CreateEnemy("HYENA JOE", 2, 6, 2000, 2000, 1000, 80, 26, 38, 45, i);
                enemy.spNum = 2;
                enemy.spName[0] = "PISTOL WHIP";
                enemy.spEffect[0] = ENEMY_SP_PARALYZE;
                enemy.spName[1] = "WHISTLE";
                enemy.spEffect[1] = ENEMY_SP_SUMMON;
                enemy.summonType = "R.COYOTE";
            }
            else if (_enemyType == "CABRA")
            {
                scr12_CreateEnemy("CABRA", 1, 9, 192, 192, 110, 70, 12, 19, rand(30, 40), i);
                enemy.spNum = 1;
                enemy.spName[0] = "SUCK";
                enemy.spEffect[0] = ENEMY_SP_LEECH;
            }
            else if (_enemyType == "DARK RIDER")
            {
                scr12_CreateEnemy("DARK RIDER", 1, 12, 410, 310, 230, 60, 27, 14, rand(30, 40), i);
                enemy.spNum = 1;
                enemy.spName[0] = "SNIPE";
                enemy.spEffect[0] = ENEMY_SP_CRIT;
            }
            else if (_enemyType == "D.CAPTAIN")
            {
                scr12_CreateEnemy("D.CAPTAIN", 1, 2, 1111, 300, 420, 70, 30, 20, 30, i);
                enemy.spNum = 3;
                enemy.spName[0] = "FLASK";
                enemy.spEffect[0] = ENEMY_SP_HEAL_SELF;
                enemy.spName[1] = "SHOUT";
                enemy.spEffect[1] = ENEMY_SP_RAISE_ALLY_ATK;
                enemy.spName[2] = "RALLY";
                enemy.spEffect[2] = ENEMY_SP_RAISE_ALLY_DEF;
                enemy.item1 = "e DAGGER";
                enemy.item2 = "MEDKIT";
            }
            else if (_enemyType == "D.SOLDIER")
            {
                scr12_CreateEnemy("D.SOLDIER", 1, 1, 235, 235, 172, 38, 12, 16, rand(20, 40), i);
                enemy.spNum = 2;
                enemy.spName[0] = "FLASK";
                enemy.spEffect[0] = ENEMY_SP_HEAL_SELF;
                enemy.spName[1] = "CHARGE";
                enemy.spEffect[1] = ENEMY_SP_CRIT;
            }
            else if (_enemyType == "BAD BETTY")
            {
                scr12_CreateEnemy("BAD BETTY", 2, 1, 2256, 1630, 1260, 92, 10, 34, 45, i);
                enemy.numShots = 2;
                enemy.spNum = 1;
                enemy.spName[0] = "COFFEE";
                enemy.spEffect[0] = ENEMY_SP_HEAL_SELF;
                enemy.item1 = "COFFEE";
                enemy.item2 = "COFFEE";
            }
            else if (_enemyType == "SHAPESHIFT")
            {
                scr12_CreateEnemy(_enemyType, 2, 2, 3333, 3333, 1666, 80, 16, 26, 20, 0);
                enemy.spNum = 6;
                enemy.spChance = 80;
                enemy.spName[0] = "WHIPS";
                enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
                enemy.spName[1] = "EXHALE";
                enemy.spEffect[1] = ENEMY_SP_POISON;
                enemy.spName[2] = "GRAB";
                enemy.spEffect[2] = ENEMY_SP_PARALYZE;
                enemy.spName[3] = "CURSE";
                enemy.spEffect[3] = ENEMY_SP_HEAL_SELF;
                enemy.spName[4] = "SCREECH";
                enemy.spEffect[4] = ENEMY_SP_SUMMON;
                enemy.summonType = "IMPLING";
                enemy.spName[5] = "DRAIN";
                enemy.spEffect[5] = ENEMY_SP_LEECH;
            }
            else if (_enemyType == "CENTIPEDE")
            {
                scr12_CreateEnemy("CENTIPEDE", 1, 24, 320, 189, 220, 30, 20, 16, 18, i);
                enemy.spNum = 1;
                enemy.spName[0] = "BITE";
                enemy.spEffect[0] = ENEMY_SP_PARALYZE;
            }
            else if (arg0 == "SKELEPEDE")
            {
                scr12_CreateEnemy("SKELEPEDE", 1, 26, 3200, 189, 600, 140, 26, 30, rand(60, 80), i);
                enemy.spNum = 1;
                enemy.spName[0] = "SKITTER";
                enemy.spEffect[0] = ENEMY_SP_LOWER_DEF;
            }
            else if (arg0 == "ALLIGATOR")
            {
                scr12_CreateEnemy("ALLIGATOR", 1, 14, 2808, 2400, 350, 200, 38, 8, rand(10, 20), i);
                enemy.spNum = 1;
                enemy.spName[0] = "TENSE";
                enemy.spEffect[0] = ENEMY_SP_RAISE_SELF_ATK;
                enemy.item1 = "i GATOR";
                enemy.item2 = "i GATOR";
            }
            else if (arg0 == "BARGEST")
            {
                scr12_CreateEnemy("BARGEST", 1, 18, 1808, 601, 190, 76, 21, 20, rand(30, 40), i);
                enemy.spNum = 1;
                enemy.spChance = 50;
                enemy.spName[0] = "HOWL";
                enemy.spEffect[0] = ENEMY_SP_SUMMON;
                enemy.summonType = "DEMONOID";
            }
            else if (arg0 == "GREENTEETH")
            {
                scr12_CreateEnemy("GREENTEETH", 1, 19, 510, 1600, 400, 102, 33, 8, rand(20, 35), i);
                enemy.spNum = 1;
                enemy.spName[0] = "RAKE";
                enemy.spEffect[0] = ENEMY_SP_CRIT;
            }
            else if (arg0 == "GIANT MOTH")
            {
                scr12_CreateEnemy("GIANT MOTH", 1, 15, 700, 20, 108, 64, 16, 30, rand(30, 60), i);
                enemy.spNum = 1;
                enemy.spName[0] = "POWDER";
                enemy.spEffect[0] = ENEMY_SP_BLIND;
                enemy.item1 = "OINTMENT";
                enemy.item2 = "OINTMENT";
            }
            else if (arg0 == "HAWK MOTH")
            {
                scr12_CreateEnemy("HAWK MOTH", 1, 35, 1000, 233, 290, 100, 16, 40, rand(30, 65), i);
                enemy.spNum = 1;
                enemy.spName[0] = "HYPNOTIZE";
                enemy.spEffect[0] = ENEMY_SP_CONFUSE;
                enemy.item1 = "OINTMENT";
                enemy.item2 = "OINTMENT";
            }
            else if (arg0 == "COTONMOUTH")
            {
                scr12_CreateEnemy("COTONMOUTH", 1, 20, 1136, 900, 280, 142, 24, 32, rand(40, 50), i);
                enemy.spNum = 1;
                enemy.spName[0] = "BITE";
                enemy.spEffect[0] = ENEMY_SP_POISON;
                enemy.item1 = "ANTIDOTE";
                enemy.item2 = "i SNAKE";
            }
            else if (arg0 == "MAMBA")
            {
                scr12_CreateEnemy("MAMBA", 1, 21, 2900, 1280, 620, 264, 36, 26, rand(40, 80), i);
                enemy.spNum = 2;
                enemy.spName[0] = "SLITHER";
                enemy.spEffect[0] = ENEMY_SP_RAISE_SELF_ATK;
                enemy.spName[1] = "STRIKE";
                enemy.spEffect[1] = ENEMY_SP_PARALYZE;
                enemy.item1 = "ANTIDOTE";
                enemy.item2 = "i SNAKE";
            }
            else if (arg0 == "DEATHSLAB")
            {
                scr12_CreateEnemy("DEATHSLAB", 1, 17, 1981, 0, 300, 60, 80, 4, rand(20, 30), i);
                enemy.spNum = 1;
                enemy.spName[0] = "BOULDER";
                enemy.spEffect[0] = ENEMY_SP_PARALYZE;
                enemy.item1 = "IRON ORE";
                enemy.item2 = "RUBY";
            }
            else if (arg0 == "PALE RIDER")
            {
                scr12_CreateEnemy("PALE RIDER", 1, 27, 1420, 900, 260, 145, 30, 24, rand(40, 50), i);
                enemy.spNum = 2;
                enemy.spName[0] = "LASSO";
                enemy.spEffect[0] = ENEMY_SP_PARALYZE;
                enemy.spName[1] = "HOWL";
                enemy.spEffect[1] = ENEMY_SP_SUMMON;
                enemy.summonType = "HANGMAN";
                enemy.item1 = "LASSO";
                enemy.item2 = "SALT";
            }
            else if (arg0 == "D.CAVALRY")
            {
                scr12_CreateEnemy("D.CAVALRY", 1, 33, 1230, 1100, 325, 110, 36, 32, rand(40, 70), i);
                enemy.spNum = 2;
                enemy.spName[0] = "LASSO";
                enemy.spEffect[0] = ENEMY_SP_PARALYZE;
                enemy.spName[1] = "MEDKIT";
                enemy.spEffect[1] = ENEMY_SP_HEAL_SELF;
                enemy.item1 = "MEDKIT";
                enemy.item2 = "c BUFFALO";
            }
            else if (arg0 == "D.ELITE")
            {
                scr12_CreateEnemy("D.ELITE", 1, 23, 801, 700, 190, 90, 32, 20, rand(30, 60), i);
                enemy.spNum = 1;
                enemy.spName[0] = "BAYONET";
                enemy.spEffect[0] = ENEMY_SP_CRIT;
            }
            else if (arg0 == "WARHOUND")
            {
                scr12_CreateEnemy("WARHOUND", 1, 32, 960, 300, 130, 160, 20, 50, rand(50, 80), i);
                enemy.spNum = 1;
                enemy.spName[0] = "GROWL";
                enemy.spEffect[0] = ENEMY_SP_LOWER_DEF;
                enemy.item1 = o12__Game.MONEY_SYMBOL + string(rand(50, 100));
                enemy.item2 = "DOGTREAT A";
            }
            else if (arg0 == "HELLCANNON")
            {
                scr12_CreateEnemy("HELLCANNON", 1, 13, 2780, 490, 166, 300, 40, 2, rand(10, 20), i);
                enemy.spNum = 1;
                enemy.spName[0] = "BLAST";
                enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
            }
            else if (arg0 == "FALLEN")
            {
                scr12_CreateEnemy("FALLEN", 1, 16, 999, 1666, 390, 176, 26, 32, rand(40, 60), i);
                enemy.item1 = o12__Game.MONEY_SYMBOL + string(rand(100, 500));
                enemy.item2 = "FEATHER";
            }
            else if (arg0 == "BEHANDLER")
            {
                scr12_CreateEnemy("BEHANDLER", 1, 28, 600, 1100, 300, 121, 24, 10, rand(50, 70), i);
                enemy.spNum = 1;
                enemy.spChance = 65;
                enemy.spName[0] = "GRAB";
                enemy.spEffect[0] = ENEMY_SP_PARALYZE;
                enemy.item1 = "P.PEAR";
                enemy.item2 = "P.PEAR";
            }
            else if (arg0 == "INFERNAL")
            {
                scr12_CreateEnemy("INFERNAL", 1, 29, 1998, 1332, 666, 160, 39, 10, rand(33, 66), i);
                enemy.spNum = 1;
                enemy.spName[0] = "FLAMES";
                enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
            }
            else if (arg0 == "VIOLATOR")
            {
                scr12_CreateEnemy("VIOLATOR", 2, 4, 5200, 5201, 1700, 290, 23, 35, 81, i);
                enemy.spNum = 2;
                enemy.spName[0] = "PAIN";
                enemy.spEffect[0] = ENEMY_SP_CRIT;
                enemy.spName[1] = "PLEASURE";
                enemy.spEffect[1] = ENEMY_SP_HEAL_SELF;
                enemy.item1 = "MEDKIT";
                enemy.item2 = "e TOOTHPIK";
            }
            else if (arg0 == "DARK MONK")
            {
                scr12_CreateEnemy("DARK MONK", 2, 5, 6100, 1800, 2000, 255, 10, 15, 60, i);
                enemy.spNum = 6;
                enemy.spChance = 80;
                enemy.spName[0] = "WHIPS";
                enemy.spEffect[0] = ENEMY_SP_PARTY_DAMAGE;
                enemy.spName[1] = "EXHALE";
                enemy.spEffect[1] = ENEMY_SP_POISON;
                enemy.spName[2] = "GRAB";
                enemy.spEffect[2] = ENEMY_SP_PARALYZE;
                enemy.spName[3] = "CURSE";
                enemy.spEffect[3] = ENEMY_SP_HEAL_SELF;
                enemy.spName[4] = "SCREECH";
                enemy.spEffect[4] = ENEMY_SP_SUMMON;
                enemy.summonType = "HORROR";
                enemy.spName[5] = "DRAIN";
                enemy.spEffect[5] = ENEMY_SP_LEECH;
                enemy.item1 = "OINTMENT";
                enemy.item2 = "HOLYWATER";
            }
        }
    }
    
    if (_smallEnemies)
    {
        for (i = mStart; i < m; i++)
        {
            col = (i - mStart) % 2;
            row = floor((i - mStart) / 2);
            enemy = instance_create(viewxRight - 40 - _smallStart - (32 * row), viewy + 24 + (64 * col), o12_battleEnemy);
            
            if (i < a)
                enemy.name = arg0;
            else if (i < (a + b))
                enemy.name = arg3;
            else if (i < (a + b + c))
                enemy.name = arg6;
            
            scr12_SetupSmallEnemy(enemy.name, enemy);
            enemy.atk = enemy.atkMax;
            enemy.def = enemy.defMax;
            enemy.evd = enemy.evdMax;
            enemy.spd = enemy.spdMax;
            enemy.battleID = i;
            enemies[i] = enemy.id;
            battleXP += enemy.xp;
            battleTeeth += enemy.teeth;
        }
    }
}
