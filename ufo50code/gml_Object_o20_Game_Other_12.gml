if (stateTimer)
    stateTimer--;

if (subState == 0)
{
    familyToEvolve = 0;
    evolveMessage = "";
    subState = 1;
}

if (subState == 1 && stateTimer == 0)
{
    if (turns < TURN_MAX && numPlayers == 1)
    {
        var _becameEgg = false;
        
        with (o20_Enemy)
        {
            if (level == ENEMY_QUEEN)
            {
                with (o20_Game)
                    scrSfx(soundEggAppear, 80);
                
                level = ENEMY_EGG;
                hp = 1;
                invincible = false;
                evolveTimer = 64;
                other.stateTimer = 64;
                _becameEgg = true;
            }
        }
        
        if (_becameEgg)
            scr20_EnemyFXOngoing();
        
        subState = 2;
    }
    else
    {
        subState = 2;
    }
}

if (subState == 2 && stateTimer == 0)
{
    enemyCount[1] = 0;
    enemyCount[2] = 0;
    enemyCount[3] = 0;
    var _evolveLimit;
    
    if (global.numPlayers == 1)
        _evolveLimit = ENEMY_EGG;
    else
        _evolveLimit = ENEMY_QUEEN;
    
    with (o20_Enemy)
    {
        if (level >= ENEMY_BABY && level < _evolveLimit)
        {
            with (other.id)
                scrSfxLoop(soundEvolve, 50);
            
            other.enemyCount[family]++;
        }
    }
    
    var e = scrIRandomRange(1, 3);
    var largestCount = 0;
    familyToEvolve = 0;
    
    repeat (3)
    {
        if (enemyCount[e] > largestCount && enemyTypes[e] >= ENEMY_BABY && enemyTypes[e] <= ENEMY_ADULT)
        {
            largestCount = enemyCount[e];
            familyToEvolve = e;
        }
        
        e++;
        
        if (e > 3)
            e = 1;
    }
    
    if (familyToEvolve)
        enemyTypes[familyToEvolve]++;
    
    if (!extinctionHappened)
    {
        var evolvedFamilies = 0;
        
        for (e = 1; e <= 3; e++)
        {
            if (enemyTypes[e] >= ENEMY_ADULT)
                evolvedFamilies++;
        }
        
        if (evolvedFamilies == 2)
        {
            for (e = 1; e <= 3; e++)
            {
                if (enemyTypes[e] == ENEMY_BABY)
                    enemyTypes[e] = ENEMY_EXTINCT;
            }
            
            extinctionHappened = true;
        }
    }
    
    for (var i = 0; i < instance_number(o20_Enemy); i += 1)
    {
        var enemyID = instance_find(o20_Enemy, i);
        
        if (verify(enemyID))
        {
            if (enemyID.family == familyToEvolve && enemyID.level >= ENEMY_BABY && enemyID.level <= ENEMY_ADULT)
            {
                enemyID.level = enemyTypes[enemyID.family];
                enemyID.evolveTimer = 64;
                stateTimer = 80;
            }
        }
    }
    
    subState = 3;
}

if (subState == 3 && stateTimer == 0)
{
    mute(soundEvolve);
    
    if (familyToEvolve)
    {
        if (enemyTypes[familyToEvolve] == ENEMY_ADULT)
        {
            var animation = instance_create(88, 64, o20_EnemyEvolveAnimation);
            
            if (enemyPowers[familyToEvolve] == POWER_HOLES)
            {
                evolveMessage = scrStringExt("cephalug", 0, 78, 0);
                
                with (animation)
                    sprite_index = s20_EvolveEnemyPurpleAlt;
            }
            else if (enemyPowers[familyToEvolve] == POWER_ARMOR)
            {
                evolveMessage = scrStringExt("armodon", 0, 78, 0);
                
                with (animation)
                    sprite_index = s20_EvolveEnemyPurple;
            }
            else if (enemyPowers[familyToEvolve] == POWER_PLATFORMS)
            {
                evolveMessage = scrStringExt("feloris", 0, 78, 0);
                
                with (animation)
                    sprite_index = s20_EvolveEnemyBlue;
            }
            else if (enemyPowers[familyToEvolve] == POWER_ANTI_TREASURE)
            {
                evolveMessage = scrStringExt("quasnar", 0, 78, 0);
                
                with (animation)
                    sprite_index = s20_EvolveEnemyBlueAlt;
            }
            else if (enemyPowers[familyToEvolve] == POWER_SHARDS)
            {
                evolveMessage = scrStringExt("shreknid", 0, 78, 0);
                
                with (animation)
                    sprite_index = s20_EvolveEnemyOrange;
            }
            else if (enemyPowers[familyToEvolve] == POWER_BODYGUARDS)
            {
                evolveMessage = scrStringExt("dragonfloosh", 0, 78, 0);
                
                with (animation)
                    sprite_index = s20_EvolveEnemyOrangeAlt;
            }
            
            scrBGM(bgm20_stingEvolve, false);
            subState = 4;
        }
        else
        {
            subState = 5;
        }
    }
    else
    {
        subState = 5;
    }
}

if (subState == 4 && stateTimer == 0)
{
    if (fire2pressed)
    {
        subState = 5;
        scrMessageSet("");
        msgInputs = false;
        
        with (o20_EnemyEvolveAnimation)
            instance_destroy();
    }
}

if (subState == 5 && stateTimer == 0)
{
    with (o20_Enemy)
    {
        if (family == other.familyToEvolve && level == ENEMY_ADULT)
        {
            scr20_EnemyFXOneshot(id);
            other.stateTimer = 16;
        }
    }
    
    subState = 6;
}

if (subState == 6 && stateTimer == 0)
    futureState = STATE_ENEMY_SPAWN;
