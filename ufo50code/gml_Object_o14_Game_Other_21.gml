if (substate == 0)
{
    substate = 1;
    scrTransition(8, 32, 0, -1, 1);
    
    with (o14_Hand)
        visible = false;
    
    set_view(1152, 0);
    
    for (var i = 0; i < 3; i++)
    {
        obj = instance_create(camera_get_view_x(view_get_camera(0)) + 24, camera_get_view_y(view_get_camera(0)) + 88 + (48 * i), o14_QRacer);
        obj.num = i;
        currQ[i].races++;
        obj.qSpeed = currQ[i].qSpeed;
        obj.clumsy = currQ[i].clumsy;
        obj.roids = currQ[i].roids;
        obj.cripple = currQ[i].cripple;
        obj.litter = currQ[i].litter;
        obj.drugs = currQ[i].drugs;
        obj.poison = currQ[i].poison;
        obj.body = currQ[i].body;
        obj.nose = currQ[i].nose;
        obj.face = currQ[i].face;
        obj.bop = currQ[i].bop;
        currQ[i].roids = false;
        currQ[i].litter = false;
        currQ[i].drugs = false;
        currQ[i].poison = false;
        currQ[i].cripple = false;
        
        if (eventType == EVENT_POLLUTION)
            obj.clumsy = 10;
        
        if (obj.roids)
            obj.qSpeed += THUG_ROIDS_AMOUNT * obj.roids;
        
        if (obj.litter)
        {
            for (var j = 0; j < (2 * obj.litter); j++)
            {
                var litter = instance_create(camera_get_view_x(view_get_camera(0)) + 64 + rand(0, 256), camera_get_view_y(view_get_camera(0)) + 96 + (48 * i), o14_Obstacle);
                litter.type = 2;
            }
        }
        
        if (obj.cripple)
        {
            obj.qSpeed -= THUG_CRIPPLE_AMOUNT * obj.cripple;
            currQ[i].qSpeed -= THUG_CRIPPLE_PERM_AMOUNT;
            
            if (currQ[i].qSpeed < 1)
                currQ[i].qSpeed = 1;
        }
        
        if (obj.drugs)
            obj.sprite_index = s14_qRunDrug;
        
        if (obj.poison)
        {
            for (var j = 0; j < ds_list_size(quibbles); j++)
            {
                if (ds_list_find_value(quibbles, j) == currQ[i])
                    ds_list_set(quibbles, j, ds_list_find_value(generalPool, poolIndex));
            }
            
            for (var j = 0; j < ds_list_size(quibbleDeck); j++)
            {
                if (ds_list_find_value(quibbleDeck, j) == currQ[i])
                    ds_list_set(quibbleDeck, j, ds_list_find_value(generalPool, poolIndex));
            }
            
            poolIndex++;
        }
    }
    
    trackType = rand(0, 3);
    
    for (var j = 0; j < 3; j++)
    {
        for (var i = 0; i < 6; i++)
        {
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + (64 * i), camera_get_view_y(view_get_camera(0)) + 80 + (48 * j), o14_Track);
            obj.type = trackType;
        }
    }
    
    for (var i = 0; i < 3; i++)
    {
        if (rand(1, 25) <= 7)
        {
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 64 + rand(0, 256), camera_get_view_y(view_get_camera(0)) + 96 + rand(0, 104), o14_Obstacle);
            obj.type = rand(0, 1);
        }
    }
    
    if (eventType == EVENT_GARBAGE)
    {
        for (var i = 0; i < 6; i++)
        {
            obj = instance_create(camera_get_view_x(view_get_camera(0)) + 64 + rand(0, 256), camera_get_view_y(view_get_camera(0)) + 96 + rand(0, 104), o14_Obstacle);
            obj.type = rand(0, 2);
        }
    }
    
    readyTimer = 100;
    
    if (global.cheatID == 2)
        substate = 0.5;
}

if (substate == 0.5)
{
    if (fire2pressed)
    {
        substate = 1;
        scrSfx(sfx_polyCountdown00, 80);
    }
}

if (substate >= 1 && substate <= 4)
{
    if (scrTransitionDone())
    {
        if (readyTimer == 100 && substate == 1)
            scrSfx(sfx_polyCountdown00, 80);
        
        if (readyTimer)
        {
            readyTimer--;
        }
        else
        {
            if (substate == 1)
                scrSfx(sfx_polyCountdown00, 80);
            
            if (substate == 2)
            {
                mute(sfx_polyCountdown00);
                scrBGM(bgm14_race);
            }
            
            readyTimer = 100;
            substate++;
        }
    }
}

if (substate == 3)
{
    with (o14_QRacer)
        state = STATE_RACING;
}

if (substate >= 3 && substate <= 5)
{
    if (eventType == EVENT_METEOR)
    {
        if ((timer % 16) == 0)
        {
            if (scrIRandomRange(1, 3) != 3)
                instance_create(0, 0, o14_Meteor);
        }
    }
    
    with (o14_QRacer)
    {
        if (state == STATE_RACING && instance_place(x, y, o14_FinishLine))
            other.winner = num;
    }
    
    var aliveCount = 3;
    
    with (o14_QRacer)
    {
        if (state == STATE_DEAD)
            aliveCount--;
    }
    
    if (aliveCount == 0)
        substate = 6;
    
    if (winner != -1)
    {
        scrBGM(bgm14_stingWin1, false);
        
        with (o14_QRacer)
        {
            state = STATE_FINISHED;
            alarm[0] = -1;
        }
        
        currQ[winner].wins++;
        var _winnerSponsor = currQ[winner].sponsor;
        
        if (_winnerSponsor != -1 && ai[_winnerSponsor] == false)
            scrWin(global.GARDEN_WIN);
        
        substate = 6;
        stateTimer = 0;
    }
}

if (substate == 6)
{
    stateTimer++;
    
    if (fire2pressed || (global.attractMode && stateTimer >= 120))
    {
        muteBGM();
        substate = 7;
        
        if (global.attractMode)
        {
            scrExitToTitleScreen();
            exit;
        }
    }
}

if (substate == 7)
{
    if (currRound < roundsToWin)
    {
        scrSfx(sfx_transition01, 50);
        scrTransition(12, 64, 0, -1, 0);
    }
    
    substate = 8;
}

if (substate == 8)
{
    if (scrTransitionDone())
    {
        with (o14_QRacer)
            instance_destroy();
        
        with (o14_Track)
            instance_destroy();
        
        with (o14_Obstacle)
            instance_destroy();
        
        if (global.cheatID == 2)
        {
            winner = -1;
            
            if (array_length(quibbles) < 3)
            {
                scrExitToTitleScreen();
                exit;
            }
            
            scr14_GetCurrQ(false);
            substate = 0;
            
            for (var i = 0; i < 3; i++)
            {
                bet[i] = scrIRandomRange(10, 1000);
                qBet[i] = scrIRandomRange(0, 2);
                
                if (!verify(currQ[i]))
                {
                    scrExitToTitleScreen();
                    exit;
                }
                
                currQ[i].roids = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
                currQ[i].cripple = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
                currQ[i].litter = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
                currQ[i].drugs = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
                currQ[i].poison = scrChoose(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1);
            }
            
            eventType = scrChoose(EVENT_NONE, EVENT_NONE, EVENT_NONE, EVENT_METEOR, EVENT_GARBAGE, EVENT_POLLUTION);
            exit;
        }
        else if (currRound < roundsToWin)
        {
            scr14_ChangeState(STATE_RACE_RESULTS);
        }
        else
        {
            scr14_ChangeState(STATE_GAME_END);
        }
    }
}
