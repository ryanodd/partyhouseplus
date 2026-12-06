if (!instance_exists(o33_Game))
    exit;

if (subState == 0)
{
    bgmTrig = false;
    
    with (o33_Castle)
    {
        if (other.lvlMapCamp[player])
            sprite_index = s33_Camp;
    }
    
    if (instance_exists(mapObj))
    {
        subState = 2;
    }
    else if (battleOn)
    {
        scrBGM(bgm33_map);
        
        if (ds_list_empty(unitPool[1]) && ds_list_empty(unitPool[2]) && ds_list_empty(reservePool[1]) && ds_list_empty(reservePool[2]))
        {
            campaignWinner = -1;
            futureState = STATE_WAR_OVER;
            exit;
        }
        
        if (winner <= 0)
        {
            moves = 0;
            player = defender;
            scrSfx(soundReturnHome, 60);
            
            with (o33_General)
            {
                gotoX = other.castleX[player];
                gotoY = other.castleY[player];
            }
            
            scrMessageSet(scrStringExt("both_return", "*", MESSAGE_MAX, 0));
            subState = 5;
            nextSubState = 1;
        }
        else
        {
            with (o33_GoldMine)
            {
                if (x == other.generalX[other.winner] && y == other.generalY[other.winner] && !destroy)
                    player = other.winner;
            }
            
            var loser;
            
            if (winner == 1)
                loser = 2;
            else
                loser = 1;
            
            if (instance_exists(gen[loser]))
            {
                if (gen[loser].x == castleX[loser] && gen[loser].y == castleY[loser])
                {
                    moves = 0;
                    player = winner;
                    subState = 1;
                }
                else
                {
                    moves = 0;
                    player = loser;
                    scrSfx(soundReturnHome, 60);
                    
                    if (instance_exists(gen[loser]))
                    {
                        gen[loser].gotoX = castleX[loser];
                        gen[loser].gotoY = castleY[loser];
                    }
                    
                    if (ds_list_empty(unitPool[loser]) && !ds_list_empty(reservePool[loser]))
                    {
                        if (numPlayers == 1 && loser == 1)
                            scrMessageSet(scrString("you_get_reserves"));
                        else
                            scrMessageSet(scrStringVal("player_get_reserves", scr33_GetPlayerColor(loser)));
                    }
                    else if (numPlayers == 1 && loser == 1)
                    {
                        scrMessageSet(scrString("you_retreat"));
                    }
                    else
                    {
                        scrMessageSet(scrStringVal("player_retreat", scr33_GetPlayerColor(loser)));
                    }
                    
                    subState = 5;
                    nextSubState = 1;
                }
            }
        }
    }
    else
    {
        scrBGM(bgm33_map);
        scrTransition(13, 32, 0, -1, true);
        moves = 0;
        
        if (firstTurn)
        {
            moves = 1;
            firstTurn = false;
        }
        
        subState = 1;
        blinkDiskTimer = 0;
        blinkDiskIndex = 0;
        blinkBonusTimer = 0;
        blinkBonusIndex = 0;
        goldDelta = 0;
    }
    
    with (o33_General)
    {
        moveToTop = false;
        swordsUp = false;
    }
    
    xTimer = 0;
    yTimer = 0;
    attacker = false;
    defender = false;
    winner = false;
    inCastle = false;
    battleOn = false;
    mapObj = -4;
}

if (subState == 1)
{
    scrMessageSet("");
    subState += 0.1;
}

if (subState == 1.1)
{
    for (var p = 1; p <= 2; p++)
    {
        if (ds_list_empty(o33_Game.unitPool[p]))
        {
            ds_list_copy(o33_Game.unitPool[p], o33_Game.reservePool[p]);
            ds_list_clear(o33_Game.reservePool[p]);
        }
    }
    
    subState += 0.1;
}

if (subState == 1.2)
{
    with (o33_GoldMine)
    {
        if (player == other.player && v1 > 0)
        {
            with (o33_Game)
                scrSfx(soundGetGold, 60);
            
            var goldEarned = 1 + other.upgrades[player][other.UP_MINING];
            other.gold[player] += goldEarned;
            other.goldDelta += goldEarned;
            v1--;
            goldTimer = 30;
            var fx = instance_create(x, y, o33_GoldFX);
            
            with (fx)
                value = goldEarned;
        }
        
        if (v1 == 0)
            destroy = true;
    }
    
    subState += 0.1;
}

if (subState == 1.3)
{
    if (instance_number(o33_GoldFX) == 0)
        subState += 0.1;
}

if (subState == 1.4)
{
    var nodeUnder = instance_position(generalX[player] + 16, generalY[player] + 16, o33_Node);
    
    if (instance_exists(nodeUnder))
    {
        if (nodeUnder.player != player)
            nodeUnder.player = player;
        
        var enemy;
        
        if (player == 1)
            enemy = 2;
        else
            enemy = 1;
        
        if (generalX[player] == castleX[enemy] && generalY[player] == castleY[enemy])
        {
            scrBGM(bgm33_stingStart, false);
            
            with (gen[player])
                moveToTop = true;
            
            with (gen[player])
                swordsUp = true;
            
            attacker = player;
            
            if (attacker == 1)
                defender = 2;
            else
                defender = 1;
            
            subState = 6;
            exit;
        }
    }
    
    subState = 2;
}

if (subState == 2)
{
    if (!instance_exists(gen[player]))
        exit;
    
    with (o33_General)
    {
        if (!isFlickering)
            flickerFlag = false;
    }
    
    if (!aiTurn)
    {
        with (gen[player])
            isFlickering = true;
    }
    
    if (moves >= moveMax[player])
    {
        with (gen[player])
            isFlickering = false;
        
        subState = 8;
        exit;
    }
    
    var nodeRight = -1;
    var nodeLeft = -1;
    var nodeUp = -1;
    var nodeDown = -1;
    var nodeXspacing = NODE_X_SPACING;
    var nodeYspacing = NODE_Y_SPACING;
    var nodeXcenter = NODE_X_CENTER;
    var nodeYcenter = NODE_Y_CENTER;
    
    with (gen[player])
    {
        if (instance_place(x, y, o33_RoadEast))
        {
            var nodeGoal = instance_position(x + nodeXspacing + nodeXcenter, y + nodeYcenter, o33_Node);
            
            if (instance_exists(nodeGoal))
                nodeRight = nodeGoal.player;
        }
        
        if (instance_place(x, y, o33_RoadWest))
        {
            var nodeGoal = instance_position((x - nodeXspacing) + nodeXcenter, y + nodeYcenter, o33_Node);
            
            if (instance_exists(nodeGoal))
                nodeLeft = nodeGoal.player;
        }
        
        if (instance_place(x, y, o33_RoadNorth))
        {
            var nodeGoal = instance_position(x + nodeXcenter, (y - nodeYspacing) + nodeYcenter, o33_Node);
            
            if (instance_exists(nodeGoal))
                nodeUp = nodeGoal.player;
        }
        
        if (instance_place(x, y, o33_RoadSouth))
        {
            var nodeGoal = instance_position(x + nodeXcenter, y + nodeYspacing + nodeYcenter, o33_Node);
            
            if (instance_exists(nodeGoal))
                nodeDown = nodeGoal.player;
        }
    }
    
    if (aiTurn)
        event_user(12);
    
    if (!scrTransitionDone())
        scrInputClearBoth();
    
    if (fire1pressed)
    {
        if (generalX[player] != castleX[player] || generalY[player] != castleY[player])
        {
            scrSfx(soundReturnHome, 60);
            moves = moveMax[player];
            scrMessageSet(scrStringExt("return_home", "*", MESSAGE_MAX, 0));
            gen[player].gotoX = castleX[player];
            gen[player].gotoY = castleY[player];
            subState = 5;
            nextSubState = 8;
            exit;
        }
        else
        {
            scrSfx(soundNope, 60);
            scrMessageSet(scrStringExt("already_home", "*", MESSAGE_MAX, 0));
        }
    }
    
    if (pressRight && nodeRight != player && nodeRight != -1)
        xTimer = NODE_X_SPACING;
    else if (pressLeft && nodeLeft != player && nodeLeft != -1)
        xTimer = -NODE_X_SPACING;
    else if (pressUp && nodeUp != player && nodeUp != -1)
        yTimer = -NODE_Y_SPACING;
    else if (pressDown && nodeDown != player && nodeDown != -1)
        yTimer = NODE_Y_SPACING;
    
    if (xTimer != 0 || yTimer != 0)
        subState = 3;
    
    if ((pressRight && nodeRight == player) || (pressLeft && nodeLeft == player) || (pressUp && nodeUp == player) || (pressDown && nodeDown == player))
    {
        scrSfx(soundNope, 60);
        scrMessageSet(scrStringExt("cant_backtrack", "*", MESSAGE_MAX, 0));
    }
}

if (subState == 3)
{
    if (!instance_exists(gen[player]))
        exit;
    
    with (gen[player])
        isFlickering = false;
    
    scrMessageSet("");
    
    if (xTimer > 0)
    {
        xTimer--;
        gen[player].x++;
    }
    
    if (xTimer < 0)
    {
        xTimer++;
        gen[player].x--;
    }
    
    if (yTimer > 0)
    {
        yTimer--;
        gen[player].y++;
    }
    
    if (yTimer < 0)
    {
        yTimer++;
        gen[player].y--;
    }
    
    var nodeUnder = instance_position(gen[player].x + 16, gen[player].y + 16, o33_Node);
    
    if (instance_exists(nodeUnder))
    {
        if (nodeUnder.player == 0)
            nodeUnder.player = player;
    }
    
    var roadUnder = instance_position(gen[player].x + 16, gen[player].y + 16, o33__Road);
    
    if (instance_exists(roadUnder))
    {
        if (roadUnder.player == 0)
            roadUnder.player = player;
    }
    
    if (xTimer == 0 && yTimer == 0)
        subState = 4;
}

if (subState == 4)
{
    if (!instance_exists(gen[player]))
        exit;
    
    moves++;
    generalX[player] = gen[player].x;
    generalY[player] = gen[player].y;
    var castleHere = instance_position(gen[player].x + 16, gen[player].y + 16, o33_Castle);
    
    if (instance_exists(castleHere))
    {
        if (castleHere.player == player)
        {
            with (o33_Node)
            {
                if (player == other.player)
                    player = 0;
            }
            
            with (o33__Road)
            {
                if (player == other.player)
                    player = 0;
            }
        }
    }
    
    var enemy;
    
    if (player == 1)
        enemy = 2;
    else
        enemy = 1;
    
    if (generalX[player] == generalX[enemy] && generalY[player] == generalY[enemy])
    {
        scrBGM(bgm33_stingStart, false);
        
        with (gen[player])
            moveToTop = true;
        
        with (gen[player])
            swordsUp = true;
        
        attacker = player;
        
        if (attacker == 1)
            defender = 2;
        else
            defender = 1;
        
        scrMessageSet(scrStringExt("battle_occurs", "*", MESSAGE_MAX, 0));
        subState = 6;
        exit;
    }
    
    var nodeUnder = instance_position(generalX[player] + 16, generalY[player] + 16, o33_Node);
    
    if (instance_exists(nodeUnder))
    {
        if (nodeUnder.player != player && nodeUnder.player != 0)
        {
            scrBGM(bgm33_stingStart, false);
            
            with (gen[player])
                swordsUp = true;
            
            attacker = player;
            
            if (attacker == 1)
                defender = 2;
            else
                defender = 1;
            
            scrMessageSet(scrStringExt("battle_occurs", "*", MESSAGE_MAX, 0));
            
            with (o33_General)
            {
                if (player != other.player)
                {
                    moveToTop = true;
                    swordsUp = true;
                    gotoX = other.generalX[other.player];
                    gotoY = other.generalY[other.player];
                }
            }
            
            subState = 5;
            nextSubState = 6;
            exit;
        }
    }
    
    with (o33__MapObject)
    {
        if (x == other.generalX[other.player] && y == other.generalY[other.player] && !destroy && player != other.player)
            other.mapObj = id;
    }
    
    if (instance_exists(mapObj))
    {
        futureState = STATE_MAP_INTERACT;
        exit;
    }
    
    if (moves >= moveMax[player])
    {
        with (gen[player])
            isFlickering = false;
        
        subState = 8;
        exit;
    }
    
    subState = 2;
    exit;
}

if (subState == 5)
{
    var generalDrifting = false;
    stateTimer++;
    
    with (o33_General)
    {
        if (gotoX != -1 || gotoY != -1)
        {
            generalDrifting = true;
            
            with (o33_Node)
            {
                if (player == other.player)
                    player = 0;
            }
            
            with (o33__Road)
            {
                if (player == other.player)
                    player = 0;
            }
            
            with (o33_Node)
            {
                if (x == o33_Game.castleX[other.player] && y == o33_Game.castleY[other.player])
                    player = other.player;
            }
            
            move_towards_point(gotoX, gotoY, 1);
            isFlickering = true;
            
            if (point_distance(x, y, gotoX, gotoY) < speed)
            {
                x = gotoX;
                y = gotoY;
                gotoX = -1;
                gotoY = -1;
                speed = 0;
                scrFlickerInit(id);
                other.generalX[player] = x;
                other.generalY[player] = y;
            }
        }
    }
    
    if (!generalDrifting && stateTimer >= 128)
    {
        stateTimer = 0;
        subState = nextSubState;
        exit;
    }
}

if (subState == 6)
{
    subState = 7;
    var noTroops1;
    
    if (ds_list_empty(unitPool[1]))
        noTroops1 = true;
    else
        noTroops1 = false;
    
    var noTroops2;
    
    if (ds_list_empty(unitPool[2]))
        noTroops2 = true;
    else
        noTroops2 = false;
    
    if (noTroops1 && noTroops2)
    {
        scrSfx(soundReturnHome, 60);
        moves = 0;
        player = defender;
        attacker = false;
        defender = false;
        scrMessageSet(scrStringExt("both_retreat", "*", MESSAGE_MAX, 0));
        
        with (o33_General)
        {
            gotoX = other.castleX[player];
            gotoY = other.castleY[player];
            swordsUp = false;
            moveToTop = false;
        }
        
        subState = 5;
        nextSubState = 1;
        exit;
    }
    else if (noTroops1)
    {
        player = 2;
        moves = 0;
        attacker = false;
        defender = false;
        
        if (numPlayers == 1)
            scrMessageSet(scrString("you_have_no_disks"));
        else
            scrMessageSet(scrStringVal("no_disks", scr33_GetPlayerColor(1)));
        
        stateTimer = 0;
        campaignWinner = 2;
        subState = 99;
        exit;
    }
    else if (noTroops2)
    {
        player = 1;
        moves = 0;
        attacker = false;
        defender = false;
        scrMessageSet(scrStringVal("no_disks", scr33_GetPlayerColor(2)));
        campaignWinner = 1;
        stateTimer = 0;
        subState = 99;
        exit;
    }
    
    if (generalX[player] == castleX[1] && generalY[player] == castleY[1])
        inCastle = 1;
    else if (generalX[player] == castleX[2] && generalY[player] == castleY[2])
        inCastle = 2;
    else
        inCastle = false;
    
    if (inCastle)
    {
        if (ds_list_empty(reservePool[inCastle]))
        {
            if (numPlayers == 1 && inCastle == 1)
                scrMessageSet(scrString("your_castle_breached"));
            else
                scrMessageSet(scrStringVal("castle_breached", scr33_GetPlayerColor(inCastle)));
        }
        else
        {
            inCastle = false;
        }
    }
}

if (subState == 7)
{
    if (textMessagePos >= textMessageLength)
        stateTimer++;
    
    if (stateTimer >= 80)
    {
        stateTimer = 0;
        
        if (!inCastle || (inCastle == 1 && lvlMapCamp[1]) || (inCastle == 2 && lvlMapCamp[2]))
        {
            var tileNW = tile_layer_find(2000, generalX[player] + 8, generalY[player] + 8);
            tileNW = tile_get_left(tileNW);
            tileNW = (tileNW - 224) / 16;
            terrainNW = tileNW;
            var tileNE = tile_layer_find(2000, generalX[player] + 24, generalY[player] + 8);
            tileNE = tile_get_left(tileNE);
            tileNE = (tileNE - 224) / 16;
            terrainNE = tileNE;
            var tileSW = tile_layer_find(2000, generalX[player] + 8, generalY[player] + 24);
            tileSW = tile_get_left(tileSW);
            tileSW = (tileSW - 224) / 16;
            terrainSW = tileSW;
            var tileSE = tile_layer_find(2000, generalX[player] + 24, generalY[player] + 24);
            tileSE = tile_get_left(tileSE);
            tileSE = (tileSE - 224) / 16;
            terrainSE = tileSE;
        }
        else
        {
            terrainNW = TERRAIN_WALL;
            terrainNE = TERRAIN_WALL;
            terrainSW = TERRAIN_WALL;
            terrainSE = TERRAIN_WALL;
        }
        
        for (i = 0; i < NODE_X_NUM; i++)
        {
            for (var j = 0; j < NODE_Y_NUM; j++)
            {
                var nodeUnder = instance_position(leftEdge + NODE_LEFT_X + NODE_X_CENTER + (NODE_X_SPACING * i), NODE_TOP_Y + NODE_X_CENTER + (NODE_Y_SPACING * j), o33_Node);
                
                if (instance_exists(nodeUnder))
                    nodeMap[i][j] = nodeUnder.player;
            }
        }
        
        mapList = false;
        var i = 0;
        
        with (o33__MapObject)
        {
            other.mapList[i][other.MAP_TYPE] = object_index;
            other.mapList[i][other.MAP_X] = x;
            other.mapList[i][other.MAP_Y] = y;
            other.mapList[i][other.MAP_V1] = v1;
            other.mapList[i][other.MAP_V2] = v2;
            other.mapList[i][other.MAP_V3] = v3;
            other.mapList[i][other.MAP_V4] = v4;
            other.mapList[i][other.MAP_DESTROY] = destroy;
            other.mapList[i][other.MAP_PLAYER] = player;
            i++;
        }
        
        battleOn = true;
        stateTimer = 0;
        subState = 9;
        exit;
    }
}

if (subState == 8)
{
    if (textMessagePos >= textMessageLength)
        stateTimer++;
    
    if (stateTimer >= 32)
    {
        stateTimer = 0;
        scrMessageSet("");
        moves = 0;
        
        if (player == 1)
            player = 2;
        else
            player = 1;
        
        subState = 1;
        exit;
    }
}

if (subState == 9)
{
    stateTimer++;
    
    if (stateTimer >= 96)
    {
        futureState = STATE_LEVEL_GEN;
        room_goto(rm33_DiscLordsBattle);
        exit;
    }
}

if (subState == 99)
{
    if (textMessagePos >= textMessageLength)
        stateTimer++;
    
    if (stateTimer >= 80)
    {
        if (campaignWinner == 1)
            scrTransition(15, 64, global.palette[25], -1, false);
        else
            scrTransition(15, 64, global.palette[29], -1, false);
        
        subState = 100;
    }
}

if (subState == 100)
{
    if (scrTransitionDone())
    {
        futureState = STATE_WAR_OVER;
        exit;
    }
}
