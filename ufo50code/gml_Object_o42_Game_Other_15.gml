if (!freezeFrame && matchTimer)
    matchTimer--;

matchTimerFormatted = ceil(matchTimer / 50);

if (objective == OBJECTIVE_RING)
{
    if (matchTimer == 1)
    {
        var ringX, ringY;
        
        do
        {
            ringX = scrIRandomRange(LEFT_BOUNDARY + 8, RIGHT_BOUNDARY - 8);
            ringX = scrQuantize(ringX - 8, 16) + 8;
            ringY = scrIRandomRange(TOP_BOUNDARY + 8, BOTTOM_BOUNDARY - 8);
            ringY = scrQuantize(ringY - 8, 16) + 8;
        }
        until (!collision_rectangle(ringX - 8, ringY - 8, ringX + 7, ringY + 7, o42_Platform, 0, 0) && !collision_rectangle(ringX - 8, ringY - 8, ringX + 7, ringY + 7, o42__Player, 0, 0));
        
        instance_create(ringX, ringY, o42_Ring);
        matchTimer = 0;
    }
    
    if (matchTimer == 0 && instance_number(o42_Ring) < (ringsRequired * 2))
    {
        var ringStillAppearing = false;
        
        with (o42_Ring)
        {
            if (state == STATE_APPEAR)
                ringStillAppearing = true;
        }
        
        if (!ringStillAppearing)
            matchTimer = ringSpawnTime;
    }
    
    var ringsComplete = -1;
    
    with (o42__Player)
    {
        if (rings >= other.ringsRequired)
            ringsComplete = fightID;
    }
    
    if (ringsComplete != -1)
    {
        futureState = STATE_MATCH_OVER;
        exit;
    }
}

if (objective == OBJECTIVE_KO && mode == MODE_NORMAL)
{
    var playerIsDead = false;
    
    with (o42__Player)
    {
        if (hp <= 0)
            playerIsDead = true;
    }
    
    if (playerIsDead || matchTimer <= 0)
    {
        futureState = STATE_MATCH_OVER;
        
        if (matchTimer <= 0)
            matchTimer = 0;
        
        exit;
    }
}

if (objective == OBJECTIVE_KO && mode == MODE_DRAFT)
{
    if (matchTimer <= 0)
    {
        futureState = STATE_MATCH_OVER;
        
        if (matchTimer <= 0)
            matchTimer = 0;
        
        exit;
    }
    
    if (teamIndex[0] == 3 || teamIndex[1] == 3)
    {
        futureState = STATE_MATCH_OVER;
        exit;
    }
    
    if (!freezeFrame)
    {
        for (var i = 0; i <= 1; i++)
        {
            if (spawnTimer[i])
            {
                matchTimer = 4950;
                spawnTimer[i]--;
                
                if (team[i][teamIndex[i]] < 10)
                {
                    char[i] = team[i][teamIndex[i]];
                    alt[i] = false;
                }
                else
                {
                    char[i] = team[i][teamIndex[i]] - 10;
                    alt[i] = true;
                }
                
                if (i == 0)
                    char0 = char[i];
                else
                    char1 = char[i];
                
                if (spawnTimer[i] == 0)
                {
                    scrSfx(soundSpawn, 65);
                    var charX = scrChoose(48, 64, 80, 96, 112, 128, 144, 160, 176, 208, 224, 240, 256, 272, 288, 304, 320, 336);
                    var charY = scrChoose(176, 160, 144, 128, 112, 96, 80, 64, 48, 24);
                    var newChar = instance_create(charX, charY, o42_SpawnPlayer);
                    
                    with (newChar)
                    {
                        fightID = i;
                        sprite_index = other.charSprite[other.char[i]];
                        image_speed = 0;
                        image_index = 0;
                        
                        if (x > 192)
                            image_xscale = -1;
                    }
                }
            }
        }
    }
}
