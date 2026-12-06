SUB_INIT = 0;
SUB_PLAY = 1;
SUB_SCORE = 2;
SUB_NEXT_POINT = 3;
SUB_WIN = 10;

if (substate == SUB_INIT)
{
    if (endingMatch)
    {
        var obj = instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), oDCut);
        
        with (obj)
        {
            style = 3;
            fontType = 1;
            fontHeight = 16;
            scrollLines = 55;
            textLingerTime = 240;
            
            for (var i = 0; i < scrollLines; i++)
            {
                strScroll[i] = scrStringManual("game_credits_22_" + string(i + 1), 0);
                strScroll[i] = string_even(strScroll[i], 3);
            }
        }
    }
    
    scr22_SwitchSub(SUB_NEXT_POINT);
}
else if (substate == SUB_PLAY)
{
    if (global.g22_timeActive)
        matchTime = max(matchTime - 1, 0);
    
    if (matchTime == 0)
    {
        if (points[LT] > points[RT])
            winner = LT;
        else if (points[RT] > points[LT])
            winner = RT;
        else
            winner = 2;
        
        scr22_SwitchSub(SUB_WIN);
        exit;
    }
    
    if (verify(o22_Ball))
    {
        if (o22_Ball.x >= (camera_get_view_x(view_get_camera(0)) + LEFT_LINE_X) && o22_Ball.x <= (camera_get_view_x(view_get_camera(0)) + RIGHT_LINE_X))
        {
            stallTime = 0;
            courtside = false;
        }
        else if (o22_Ball.x < (camera_get_view_x(view_get_camera(0)) + LEFT_LINE_X) && courtside != LEFT)
        {
            courtside = LEFT;
            stallTime = 0;
            sideChanges++;
        }
        else if (o22_Ball.x > (camera_get_view_x(view_get_camera(0)) + RIGHT_LINE_X) && courtside != RIGHT)
        {
            courtside = RIGHT;
            stallTime = 0;
            sideChanges++;
        }
    }
    
    if (global.g22_enforceRules)
    {
        if (penaltyTimer != -1)
        {
            if (penaltyTimer-- <= 0)
            {
                penaltyTimer = -1;
                scr22_Penalty(penaltySide, scrString("weapon_foul"), -1);
            }
        }
        else if (penaltyTimer == -1)
        {
            stallTime++;
            
            with (o22__Player)
            {
                if (other.numPlayers <= 2 && state == STATE_STUNNED && faceDir == -other.courtside)
                    other.stallTime = 0;
                
                if (state == STATE_BALL_DEADLOCK)
                    other.stallTime = 0;
            }
            
            if (stallTime > INACTION_TIME)
            {
                if (courtside == LEFT)
                    scr22_Penalty(LT, scrString("stalling"), sfx_time00);
                else if (courtside == RIGHT)
                    scr22_Penalty(RT, scrString("stalling"), sfx_time00);
                
                stallTime = 0;
            }
        }
    }
    
    if (sideChanges > 0)
    {
        with (o22__Player)
        {
            if (ai)
            {
                aiLevel = ceil(aiLevelStart - (other.sideChanges / 4));
                
                if (aiLevel < -9)
                    aiLevel = -9;
            }
        }
    }
    else
    {
        with (o22__Player)
        {
            if (ai)
                aiLevel = ceil(aiLevelStart);
        }
    }
    
    if (endingMatch && !instance_exists(oDCut) && fire2pressed)
        scrExitToTitleScreen();
    
    if (verify(o22_Ball))
    {
        if (o22_Ball.x < (camera_get_view_x(view_get_camera(0)) - 16))
        {
            scr22_SwitchSub(SUB_SCORE);
            lastScored = RT;
        }
        else if (o22_Ball.x > (camera_get_view_x(view_get_camera(0)) + 384 + 16))
        {
            scr22_SwitchSub(SUB_SCORE);
            lastScored = LT;
        }
        else if (o22_Ball.y < camera_get_view_y(view_get_camera(0)) || o22_Ball.y > (camera_get_view_y(view_get_camera(0)) + 216 + 16))
        {
            scr22_SwitchSub(SUB_NEXT_POINT);
            lastScored = scrChoose(LT, RT);
        }
        else if (collision_rectangle(o22_Ball.bbox_left, o22_Ball.bbox_top, bboxRight(o22_Ball), bboxBottom(o22_Ball), o22__Wall, 0, 1))
        {
            wallTimer++;
            
            if (wallTimer >= 120)
            {
                scr22_SwitchSub(SUB_NEXT_POINT);
                lastScored = scrChoose(LT, RT);
                wallTimer = 0;
            }
        }
        else
        {
            wallTimer = 0;
        }
    }
}
else if (substate == SUB_SCORE)
{
    if (miscCount == 0)
    {
        var teamScoredOn = !lastScored;
        var teamScoring = lastScored;
        penaltyTimer = -1;
        
        if (teamScoredOn == 0)
            pointsLost++;
        
        points[teamScoring]++;
        
        if (points[teamScoring] >= global.g22_scoreGoal)
        {
            winner = teamScoring;
            scr22_SwitchSub(SUB_WIN);
        }
        else
        {
            if (!endingMatch)
            {
                if (numPlayers != 4)
                {
                    if (teamScoring == LT)
                        scrBGM(winStinger[p1_sel], false);
                    else
                        scrBGM(winStinger[p2_sel], false);
                }
                else if (lastHitter[teamScoring] != -1)
                {
                    scrBGM(winStinger[lastHitter[teamScoring]], false);
                }
            }
            
            with (o22_Ref)
            {
                scr22_SwitchState(STATE_AWARD_POINT);
                lookDirection = teamScoring;
            }
        }
        
        with (o22_Ball)
            scr22_SwitchState(STATE_INACTIVE);
        
        lastSide = NONE;
        rallyHits = 0;
        courtside = 0;
        sideChanges = 0;
        stallTime = 0;
        onServe = true;
        
        with (o22__Player)
        {
            chargeCount = 0;
            stunCount = 0;
            z = 0;
            zVel = 0;
            scr22_SwitchState(STATE_POSE);
        }
        
        if (teamScoring == LT)
        {
            with (o22_PlayerL)
                sprite_index = sprWin;
            
            with (o22_PlayerR)
            {
                sprite_index = sprLose;
                alarm[11] = 1;
            }
        }
        else
        {
            with (o22_PlayerL)
            {
                sprite_index = sprLose;
                alarm[11] = 1;
            }
            
            with (o22_PlayerR)
                sprite_index = sprWin;
        }
        
        miscCount = 1;
    }
    else if (miscCount > 0)
    {
        if (miscCount++ >= 100)
            scr22_SwitchSub(SUB_NEXT_POINT);
    }
}
else if (substate == SUB_NEXT_POINT)
{
    if (miscCount == 0)
    {
        with (o22_Ball)
            scr22_SwitchState(STATE_INACTIVE);
        
        wallTimer = 0;
        
        with (o22__Player)
        {
            aiLevel = aiLevelStart;
            scr22_SwitchState(STATE_RESET);
        }
        
        miscCount = 1;
    }
    else if (miscCount == 1)
    {
        var stillResetting = false;
        
        with (o22__Player)
        {
            if (state == STATE_RESET)
                stillResetting = true;
        }
        
        if (!stillResetting)
        {
            with (o22_Ref)
            {
                scr22_SwitchState(STATE_TOSS_BALL);
                
                if (o22_Game.lastScored == NONE)
                    lookDirection = RT;
                else
                    lookDirection = !o22_Game.lastScored;
            }
            
            miscCount = 2;
        }
    }
    else if (miscCount == 2)
    {
        var ballReleased = false;
        
        with (o22_Ref)
        {
            if (substate >= 3)
                ballReleased = true;
        }
        
        if (ballReleased)
        {
            with (o22__Player)
            {
                scr22_SwitchState(STATE_ACTIVE);
                
                with (o22__Player)
                {
                    if (ai && scrIRandomRange(1, 6) < ammo && ammo >= 2)
                    {
                        chargeCount = 0.2;
                        fire1 = true;
                    }
                }
            }
            
            scr22_SwitchSub(SUB_PLAY);
        }
    }
}
else if (substate == SUB_WIN)
{
    if (global.attractMode || endingMatch)
    {
        scrExitToTitleScreen();
        exit;
    }
    
    scr22_SwitchState(STATE_MATCH_OVER);
}
