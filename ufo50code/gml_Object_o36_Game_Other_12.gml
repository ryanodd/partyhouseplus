if (substate == 0)
{
    substate = 1;
    
    if (prevState == STATE_ROLODEX)
    {
        selectorX = 0;
        selectorY = 0;
    }
    else if (prevState == STATE_START_PARTY)
    {
        selectorX = 1;
        selectorY = 0;
    }
    else if (prevState == STATE_BUSTED)
    {
        selectorX = 2;
        selectorY = 0;
        substate = 4;
    }
    
    bringCounter = 0;
    currPrestige = scr36_GetPrestige();
}

if (substate == 1 || substate == 4 || substate == 6 || substate == 7 || substate == 8 || substate == 10 || substate == 11)
{
    selOn = true;
    var moved;
    
    if (substate == 1)
        moved = scr36_HandleMovement(0, capacity[cp] + 2);
    else
        moved = scr36_HandleMovement(2, ds_list_size(party) + 2);
    
    if (moved)
    {
        if (substate == 1)
            scrSfx(soundNaviA, 10);
        else
            scrSfx(soundNaviD, 10);
    }
    
    selIndex = scr36_GetIndex(selectorX, selectorY, 2);
    
    if (selIndex >= 0 && selIndex < ds_list_size(party))
        selCard = ds_list_find_value(party, selIndex);
    else
        selCard = -4;
    
    if (moved && nextCard != -4)
    {
        if (selIndex == -1)
        {
            messageColor = 16777215;
            scr36_MessageSet(scrStringVal("let_in", string(nextCard.name)));
        }
        else
        {
            scr36_MessageSet("");
        }
    }
}

if (doorSoundBuffered)
{
    scrSfx(soundDoorOpen, 40);
    doorSoundBuffered = false;
}

if (substate == 1)
{
    if (debug)
    {
        debug = false;
        selIndex = -1;
        scr36_LuckPushingAI();
    }
    
    if (fire2pressed && selIndex == -1)
    {
        if (!bgmTrig)
        {
            if (capacity[cp] < 8)
                scrBGM(bgmParty[0]);
            else if (capacity[cp] < 17)
                scrBGM(bgmParty[1]);
            else if (capacity[cp] < 26)
                scrBGM(bgmParty[2]);
            else
                scrBGM(bgmParty[3]);
            
            bgmTrig = true;
        }
        
        if (ds_list_size(party) < capacity[cp])
        {
            nextCard = -4;
            
            with (o36_Door)
                image_speed = 0.2;
            
            substate = 2;
            
            with (o36_Card)
                flickerActionTimer = 0;
        }
        else
        {
            scrSfx(soundText, 15);
            messageColor = 16777215;
            scr36_MessageSet(scrString("no_room"));
        }
    }
    else if (fire1pressed && selIndex == -1)
    {
        if (nextCard != -4)
        {
            scrSfx(soundBootOut, 50);
            messageColor = 16777215;
            scr36_MessageSet(scrStringVal("sent_away", nextCard.name));
            ds_list_delete(draw_pile, 0);
            ds_list_add(booted, nextCard);
            nextCard = -4;
        }
        else if (ds_list_size(party) < 1)
        {
            scrSfx(soundText, 15);
            messageColor = 16777215;
            scr36_MessageSet(scrString("dont_end"));
        }
        else
        {
            scrBGM(bgm36_stingPartyEndA, false);
            bgmTrig = false;
            
            with (o36_Card)
                flickerActionTimer = 0;
            
            nextCard = -4;
            messageColor = 16777215;
            scr36_MessageSet(scrString("ended_party"));
            scr36_ChangeState(STATE_SCORE);
            phase = PHASE_SCORING;
            exit;
        }
    }
    else if (fire2pressed && selIndex == -2)
    {
        scrSfx(soundTransitionA, 60);
        selOn = false;
        messageColor = 16777215;
        scr36_MessageSet(scrString("open_rolodex"));
        scr36_ChangeState(STATE_ROLODEX);
        exit;
    }
    else if (fire2pressed && selCard != -4)
    {
        if (selCard.bounce)
        {
            mute(soundCancel);
            scrSfx(soundSelectSpecial, 20);
            tSelector = 3;
            
            with (o36_Card)
                flickerActionTimer = 0;
            
            messageColor = global.palette[10];
            
            if (selCard.type != CHAR_GHOST)
                scr36_MessageSet(scrString("boot_out"));
            else
                scr36_MessageSet(scrString("scare_away"));
            
            substate = 4;
            actionCard = selCard;
        }
        else if (selCard.photo)
        {
            mute(soundCancel);
            scrSfx(soundSelectSpecial, 20);
            
            with (o36_Card)
                flickerActionTimer = 0;
            
            messageColor = global.palette[4];
            scr36_MessageSet(scrString("photograph"));
            substate = 6;
            actionCard = selCard;
        }
        else if (selCard.matchmaker)
        {
            mute(soundCancel);
            scrSfx(soundSelectSpecial, 20);
            
            with (o36_Card)
                flickerActionTimer = 0;
            
            messageColor = global.palette[7];
            scr36_MessageSet(scrString("fall_in_love_1"));
            substate = 7;
            actionCard = selCard;
        }
        else if (selCard.reform)
        {
            with (o36_Card)
                flickerActionTimer = 0;
            
            numTM = 0;
            
            for (var i = 0; i < ds_list_size(party); i++)
            {
                if (ds_list_find_value(party, i).troublemaker)
                    numTM++;
            }
            
            if (numTM > 0)
            {
                scrSfx(soundPacify, 50);
                messageColor = global.palette[6];
                scr36_MessageSet(scrString("trouble_reform"));
                selCard.reform = -1;
                
                for (var i = 0; i < ds_list_size(party); i++)
                {
                    if (ds_list_find_value(party, i).troublemaker)
                    {
                        ds_list_find_value(party, i).flickerTimer = 32;
                        ds_list_find_value(party, i).troublemaker = false;
                        ds_list_find_value(party, i).reformed = true;
                    }
                }
                
                totalTrouble = scr36_GetTrouble();
                currPrestige = scr36_GetPrestige();
            }
            else
            {
                scrSfx(soundText, 15);
                messageColor = 16777215;
                scr36_MessageSet(scrString("no_trouble"));
            }
        }
        else if (selCard.upgrade)
        {
            scrSfx(soundSelectSpecial, 50);
            
            with (o36_Card)
                flickerActionTimer = 0;
            
            messageColor = global.palette[3];
            scr36_MessageSet(scrString("makeover"));
            substate = 10;
            actionCard = selCard;
        }
        else if (selCard.magicSwap)
        {
            mute(soundCancel);
            scrSfx(soundSelectSpecial, 20);
            
            with (o36_Card)
                flickerActionTimer = 0;
            
            messageColor = global.palette[7];
            scr36_MessageSet(scrString("swap_out"));
            substate = 11;
            actionCard = selCard;
        }
        else if (selCard.reshuffle)
        {
            scrSfx(soundGoOutside, 50);
            
            with (o36_Card)
                flickerActionTimer = 0;
            
            selCard.reshuffle = -1;
            
            for (var i = 0; i < ds_list_size(party); i++)
                ds_list_add(draw_pile, ds_list_find_value(party, i));
            
            ds_list_clear(party);
            scrShuffle(draw_pile);
            nextCard = -4;
            messageColor = global.palette[19];
            
            if (selCard.type != CHAR_ATHLETE)
                scr36_MessageSet(scrString("went_outside_1"));
            else
                scr36_MessageSet(scrString("went_outside_2"));
            
            totalTrouble = scr36_GetTrouble();
            currPrestige = scr36_GetPrestige();
        }
        else if (selCard.refresh)
        {
            var actionsToRefresh = false;
            
            for (var i = 0; i < ds_list_size(party); i++)
            {
                if (ds_list_find_value(party, i).bounce < 0 || ds_list_find_value(party, i).peek < 0 || ds_list_find_value(party, i).phone < 0 || ds_list_find_value(party, i).reshuffle < 0 || ds_list_find_value(party, i).photo < 0 || ds_list_find_value(party, i).matchmaker < 0 || ds_list_find_value(party, i).reform < 0 || ds_list_find_value(party, i).upgrade < 0 || ds_list_find_value(party, i).magicSwap < 0 || ds_list_find_value(party, i).greet < 0)
                {
                    ds_list_find_value(party, i).flickerActionTimer = 128;
                    actionsToRefresh = true;
                }
            }
            
            if (actionsToRefresh)
            {
                scrSfx(soundRefresh, 50);
                selCard.refresh = -1;
                scr36_RefreshCharActions(1);
                messageColor = global.palette[14];
                scr36_MessageSet(scrString("actions_refreshed"));
            }
            else
            {
                scrSfx(soundText, 15);
                messageColor = 16777215;
                scr36_MessageSet(scrString("no_actions"));
            }
        }
        else if (selCard.greet)
        {
            if (ds_list_size(party) < capacity[cp] && !ds_list_empty(draw_pile))
            {
                scrSfx(soundDoorOpen, 40);
                selOn = false;
                
                with (o36_Card)
                    flickerActionTimer = 0;
                
                with (o36_Door)
                    image_speed = 0.2;
                
                selCard.greet = -1;
                nextCard = -4;
                greeting = true;
                substate = 2;
            }
            else if (ds_list_size(party) >= capacity[cp])
            {
                scrSfx(soundText, 15);
                messageColor = 16777215;
                scr36_MessageSet(scrString("no_room"));
            }
            else
            {
                scrSfx(soundText, 15);
                messageColor = 16777215;
                scr36_MessageSet(scrString("empty_rolodex"));
            }
        }
        else if (selCard.phone)
        {
            if (ds_list_size(party) < capacity[cp] && !ds_list_empty(draw_pile))
            {
                mute(soundCancel);
                scrSfx(soundOpenFetch, 20);
                messageColor = global.palette[7];
                scr36_MessageSet(scrString("fetch_anyone"));
                scr36_ChangeState(STATE_FETCH);
                actionCard = selCard;
                exit;
            }
            else
            {
                scrSfx(soundText, 15);
                messageColor = 16777215;
                
                if (ds_list_size(party) >= capacity[cp])
                    scr36_MessageSet(scrString("no_room"));
                else
                    scr36_MessageSet(scrString("empty_rolodex"));
            }
        }
        else if (selCard.peek)
        {
            if (nextCard != -4)
            {
                scrSfx(soundText, 15);
                messageColor = 16777215;
                scr36_MessageSet(scrString("already_know"));
            }
            else if (ds_list_empty(draw_pile))
            {
                scrSfx(soundText, 15);
                messageColor = 16777215;
                scr36_MessageSet(scrString("empty_rolodex"));
            }
            else
            {
                scrSfx(soundPeek, 50);
                selCard.peek = -1;
                nextCard = ds_list_find_value(draw_pile, 0);
                messageColor = global.palette[13];
                scr36_MessageSet(scrStringVal("at_the_door", string(nextCard.name)));
                actionCard = selCard;
            }
        }
        else
        {
            scrSfx(soundText, 15);
            messageColor = 16777215;
            scr36_MessageSet(scrString("this_person_no_action"), true);
        }
    }
    else if (fire2pressed)
    {
        scrSfx(soundText, 15);
        messageColor = 16777215;
        
        if (selectorX == 6 && selectorY == 2)
            scr36_MessageSet(scrStringManual("game_meta_message_36", 0));
        else
            scr36_MessageSet(scrString("nothing_here"));
    }
    else if (fire1pressed)
    {
        scrSfx(soundNaviA, 10);
        selectorX = 1;
        selectorY = 0;
        selIndex = scr36_GetIndex(selectorX, selectorY, 2);
    }
}
else if (substate == 4)
{
    if (phase == PHASE_BUSTED && (stateTimer++ < 60 || textMessagePos < textMessageLength))
    {
        selOn = false;
        exit;
    }
    
    selOn = true;
    
    if (fire1pressed && phase != PHASE_BUSTED)
    {
        mute(soundSelectSpecial);
        scrSfx(soundCancel, 5);
        scr36_MessageSet("");
        substate = 1;
    }
    else if (fire2pressed && selCard != -4)
    {
        if (phase == PHASE_PARTY)
        {
            scrSfx(soundBootOut, 50);
            ds_list_delete(party, selIndex);
            actionCard.bounce = -1;
            ds_list_add(booted, selCard);
            messageColor = global.palette[10];
            
            if (selCard == actionCard)
                scr36_MessageSet(scrStringVal("sent_home", selCard.name));
            else if (actionCard.type != CHAR_GHOST)
                scr36_MessageSet(scrStringVal("booted_out", selCard.name));
            else
                scr36_MessageSet(scrStringVal("scared_away", selCard.name));
            
            totalTrouble = scr36_GetTrouble();
            currPrestige = scr36_GetPrestige();
            
            if (totalTrouble >= TROUBLE_THRESHOLD)
            {
                mute(global.SFX);
                scrBGM(bgm36_stingPartyEndB, false);
                bgmTrig = false;
                messageColor = global.palette[9];
                scr36_MessageSet(scrString("cops_show_up"));
                scr36_ChangeState(STATE_BUSTED);
                exit;
            }
            
            substate = 1;
        }
        else if (phase == PHASE_BUSTED)
        {
            scrSfx(soundBootOut, 50);
            ds_list_delete(party, selIndex);
            totalTrouble = scr36_GetTrouble();
            currPrestige = scr36_GetPrestige();
            selCard.probation = PROBATION_TIME;
            messageColor = global.palette[10];
            scr36_MessageSet(scrStringVal("banned", selCard.name, PROBATION_TIME));
            substate = 5;
            stateTimer = 0;
        }
    }
    else if (fire2pressed && selCard == -4)
    {
        messageColor = 16777215;
        scr36_MessageSet(scrString("nobody_here"));
    }
}
else if (substate == 7)
{
    if (fire1pressed)
    {
        mute(soundSelectSpecial);
        scrSfx(soundCancel, 5);
        scr36_MessageSet("");
        substate = 1;
    }
    else if (fire2pressed && selCard != -4)
    {
        mute(soundCancel);
        scrSfx(soundMatchA, 20);
        draw_set_color(global.palette[7]);
        scr36_MessageSet(scrString("fall_in_love_2"));
        matchCard = selCard;
        matchIndex = selIndex;
        matchX = selectorX;
        matchY = selectorY;
        substate = 8;
    }
    else if (fire2pressed && selCard == -4)
    {
        scrSfx(soundText, 15);
        messageColor = 16777215;
        scr36_MessageSet(scrString("nobody_here"));
    }
}
else if (substate == 8)
{
    if (fire1pressed)
    {
        mute(soundMatchA);
        scrSfx(soundCancel, 5);
        scr36_MessageSet("");
        substate = 1;
    }
    else if (fire2pressed && selCard != -4 && abs(selIndex - matchIndex) == 1)
    {
        scrSfx(soundMatchB, 51);
        ds_list_delete(party, max(selIndex, matchIndex));
        ds_list_delete(party, min(selIndex, matchIndex));
        actionCard.matchmaker = -1;
        ds_list_add(booted, selCard);
        ds_list_add(booted, matchCard);
        messageColor = global.palette[7];
        scr36_MessageSet(scrStringVal("lovers_left", matchCard.name, selCard.name));
        totalTrouble = scr36_GetTrouble();
        currPrestige = scr36_GetPrestige();
        
        if (totalTrouble >= TROUBLE_THRESHOLD)
        {
            mute(global.SFX);
            scrBGM(bgm36_stingPartyEndB, false);
            bgmTrig = false;
            messageColor = global.palette[9];
            scr36_MessageSet(scrString("cops_show_up"));
            scr36_ChangeState(STATE_BUSTED);
            exit;
        }
        
        substate = 1;
    }
    else if (fire2pressed && selCard == -4)
    {
        scrSfx(soundText, 15);
        messageColor = 16777215;
        scr36_MessageSet(scrString("nobody_here"));
    }
    else if (fire2pressed && abs(matchIndex - selIndex) > 1)
    {
        scrSfx(soundText, 15);
        messageColor = 16777215;
        scr36_MessageSet(scrString("must_be_adjacent"));
    }
    else if (fire2pressed && selCard == matchCard)
    {
        messageColor = 16777215;
        scr36_MessageSet(scrString("same_person_warning"));
    }
}
else if (substate == 6)
{
    if (fire1pressed)
    {
        mute(soundSelectSpecial);
        scrSfx(soundCancel, 5);
        scr36_MessageSet("");
        substate = 1;
    }
    else if (fire2pressed && selCard != -4)
    {
        scrSfx(soundPhoto, 50);
        selCard.flickerTimer = 32;
        actionCard.photo = -1;
        scoreStart = selIndex;
        scoreEnd = selIndex + 1;
        scr36_ChangeState(STATE_SCORE);
        stateTimer = 68;
        exit;
    }
    else if (fire2pressed && selCard == -4)
    {
        scrSfx(soundText, 15);
        messageColor = 16777215;
        scr36_MessageSet(scrString("nobody_here"));
    }
}
else if (substate == 10)
{
    if (fire1pressed)
    {
        mute(soundSelectSpecial);
        scrSfx(soundCancel, 5);
        scr36_MessageSet("");
        substate = 1;
    }
    else if (fire2pressed && selCard != -4)
    {
        if (selCard.popularity < 9)
        {
            scrSfx(soundPopular, 50);
            messageColor = global.palette[3];
            scr36_MessageSet(scrStringVal("more_popular", selCard.name));
            actionCard.upgrade = -1;
            selCard.flickerTimer = 32;
            selCard.popularity++;
            substate = 1;
            exit;
        }
        else
        {
            scrSfx(soundText, 15);
            messageColor = 16777215;
            scr36_MessageSet(scrStringVal("popular_limit", selCard.name));
        }
    }
    else if (fire2pressed && selCard == -4)
    {
        scrSfx(soundText, 15);
        messageColor = 16777215;
        scr36_MessageSet(scrString("nobody_here"));
    }
}
else if (substate == 11)
{
    if (fire1pressed)
    {
        mute(soundSelectSpecial);
        scrSfx(soundCancel, 5);
        scr36_MessageSet("");
        substate = 1;
    }
    else if (fire2pressed && selCard != -4)
    {
        var starSwapper = -4;
        var nonStarSwapper = -4;
        var _start = scrIRandomRange(0, ds_list_size(draw_pile) - 1);
        var i = _start;
        
        repeat (ds_list_size(draw_pile))
        {
            if (ds_list_find_value(draw_pile, i).prestige)
                starSwapper = i;
            else
                nonStarSwapper = i;
            
            i++;
            
            if (i >= ds_list_size(draw_pile))
                i = 0;
        }
        
        if (selCard.prestige == 0)
        {
            if (starSwapper != -4)
            {
                scrSfx(soundMagicSwap, 50);
                messageColor = global.palette[7];
                scr36_MessageSet(scrString("swap_in_1"));
                var swapOutChar = ds_list_find_value(party, selIndex);
                ds_list_delete(party, selIndex);
                ds_list_insert(party, selIndex, ds_list_find_value(draw_pile, starSwapper));
                ds_list_delete(draw_pile, starSwapper);
                ds_list_add(booted, swapOutChar);
                actionCard.magicSwap = -1;
                newCard = ds_list_find_value(party, selIndex);
                newCard.flickerTimer = 32;
                
                if (verify(nextCard) && newCard.name == nextCard.name)
                    nextCard = -4;
                
                substate = 9;
            }
            else
            {
                scrSfx(soundText, 15);
                messageColor = 16777215;
                scr36_MessageSet(scrString("no_stars"));
            }
        }
        else if (selCard.prestige)
        {
            if (nonStarSwapper != -4)
            {
                scrSfx(soundMagicSwap, 50);
                messageColor = global.palette[7];
                scr36_MessageSet(scrString("swap_in_2"));
                var swapOutChar = ds_list_find_value(party, selIndex);
                ds_list_delete(party, selIndex);
                ds_list_insert(party, selIndex, ds_list_find_value(draw_pile, nonStarSwapper));
                ds_list_delete(draw_pile, nonStarSwapper);
                ds_list_add(booted, swapOutChar);
                actionCard.magicSwap = -1;
                newCard = ds_list_find_value(party, selIndex);
                newCard.flickerTimer = 32;
                
                if (verify(nextCard) && newCard.name == nextCard.name)
                    nextCard = -4;
                
                substate = 9;
            }
            else
            {
                scrSfx(soundText, 15);
                messageColor = 16777215;
                scr36_MessageSet(scrString("no_non_stars"));
            }
        }
    }
    else if (fire2pressed && selCard == -4)
    {
        scrSfx(soundText, 15);
        messageColor = 16777215;
        scr36_MessageSet(scrString("nobody_here"));
    }
}

if (substate == 3)
{
    selOn = false;
    
    if (bringCounter)
    {
        stateTimer++;
        
        if (stateTimer == 1)
        {
            messageColor = global.palette[4];
            scr36_MessageSet(scrString("bringer"));
        }
        
        if (stateTimer == 100)
        {
            bringCounter--;
            stateTimer = 0;
            substate = 2;
        }
    }
}

if (substate == 5)
{
    selOn = false;
    stateTimer++;
    
    if (stateTimer == 270)
    {
        if (popularity[cp] >= 3 || money[cp] >= (capacity[cp] - 3))
            scr36_ChangeState(STATE_STORE);
        else
            scr36_ChangeState(STATE_START_PARTY);
        
        exit;
    }
}

if (substate == 2)
{
    substate = 9;
    scr36_MessageSet("");
    nextCard = -4;
    
    if (ds_list_size(draw_pile) == 0)
    {
        scrSfx(soundText, 15);
        messageColor = 16777215;
        scr36_MessageSet(scrString("empty_rolodex"));
        bringCounter = 0;
        substate = 1;
        exit;
    }
    
    tNewCard = 3;
    newCard = ds_list_find_value(draw_pile, 0);
    ds_list_insert(party, 0, newCard);
    ds_list_delete(draw_pile, 0);
    
    if (greeting)
    {
        scoreStart = 0;
        scoreEnd = 1;
        scr36_ChangeState(STATE_SCORE);
        stateTimer = 68;
        exit;
    }
}

if (substate == 9)
{
    substate = 1;
    var _werewolfArrived = false;
    
    if (newCard.werewolf)
    {
        _werewolfArrived = true;
        
        if (!newCard.troublemaker)
        {
            scrSfx(soundWerewolf, 50);
            messageColor = 16777215;
            scr36_MessageSet(scrStringVal("wolf_form", newCard.name));
            newCard.flickerTimer = 32;
            newCard.troublemaker = true;
            newCard.sprite_index = s36_Werewolf2;
        }
        else
        {
            scrSfx(soundWerewolf, 50);
            messageColor = 16777215;
            scr36_MessageSet(scrStringVal("human_form", newCard.name));
            newCard.flickerTimer = 32;
            newCard.troublemaker = false;
            newCard.sprite_index = s36_Werewolf1;
        }
    }
    
    var oldTotalTrouble = totalTrouble;
    totalTrouble = scr36_GetTrouble();
    currPrestige = scr36_GetPrestige();
    var bringerArrived = false;
    
    if (newCard != -4)
    {
        if (newCard.bring > 0)
            bringerArrived = true;
    }
    
    if (newCard.entranceBonus && newCard.popularity < 9)
    {
        scrSfx(soundPopular, 50);
        messageColor = 16777215;
        scr36_MessageSet(scrStringVal("more_popular", newCard.name));
        newCard.flickerTimer = 32;
        newCard.popularity += newCard.entranceBonus;
    }
    
    if (bringerArrived)
    {
        scrSfx(soundBring, 50);
        bringCounter += newCard.bring;
        substate = 3;
    }
    else if (ds_list_size(party) > capacity[cp])
    {
        mute(global.SFX);
        scrBGM(bgm36_stingPartyEndB, false);
        bgmTrig = false;
        messageColor = global.palette[9];
        scr36_MessageSet(scrString("overflow"));
        scr36_ChangeState(STATE_BUSTED);
    }
    else if (totalTrouble >= TROUBLE_THRESHOLD)
    {
        mute(global.SFX);
        scrBGM(bgm36_stingPartyEndB, false);
        bgmTrig = false;
        messageColor = global.palette[9];
        scr36_MessageSet(scrString("cops_show_up"));
        scr36_ChangeState(STATE_BUSTED);
    }
    else if (bringCounter)
    {
        substate = 3;
    }
    else if (ds_list_size(party) == capacity[cp])
    {
        var unusedActions = false;
        
        for (var i = 0; i < ds_list_size(party); i++)
        {
            if (ds_list_find_value(party, i).bounce > 0 || ds_list_find_value(party, i).reshuffle > 0 || ds_list_find_value(party, i).photo > 0 || ds_list_find_value(party, i).matchmaker > 0 || ds_list_find_value(party, i).upgrade > 0 || ds_list_find_value(party, i).magicSwap > 0)
            {
                ds_list_find_value(party, i).flickerActionTimer = 800;
                unusedActions = true;
            }
        }
        
        if (unusedActions)
        {
            for (var i = 0; i < ds_list_size(party); i++)
            {
                if (ds_list_find_value(party, i).reform > 0)
                    ds_list_find_value(party, i).flickerActionTimer = 800;
            }
        }
        
        var prestigeChars = 0;
        
        for (var i = 0; i < ds_list_size(deck[cp]); i++)
        {
            var c = ds_list_find_value(deck[cp], i);
            
            if (c.prestige > 0)
                prestigeChars++;
        }
        
        if (prestigeChars > 0)
        {
            for (var i = 0; i < ds_list_size(party); i++)
            {
                if (ds_list_find_value(party, i).magicSwap > 0)
                {
                    ds_list_find_value(party, i).flickerActionTimer = 800;
                    unusedActions = true;
                }
            }
        }
        
        var actionsToRefresh = false;
        
        for (var i = 0; i < ds_list_size(party); i++)
        {
            if (ds_list_find_value(party, i).bounce < 0 || ds_list_find_value(party, i).peek < 0 || ds_list_find_value(party, i).phone < 0 || ds_list_find_value(party, i).reshuffle < 0 || ds_list_find_value(party, i).photo < 0 || ds_list_find_value(party, i).matchmaker < 0 || ds_list_find_value(party, i).reform < 0 || ds_list_find_value(party, i).upgrade < 0 || ds_list_find_value(party, i).magicSwap < 0 || ds_list_find_value(party, i).greet < 0)
                actionsToRefresh = true;
        }
        
        if (actionsToRefresh)
        {
            for (var i = 0; i < ds_list_size(party); i++)
            {
                if (ds_list_find_value(party, i).refresh > 0)
                {
                    ds_list_find_value(party, i).flickerActionTimer = 800;
                    unusedActions = true;
                }
            }
        }
        
        if (!unusedActions)
        {
            mute(global.SFX);
            scrBGM(bgm36_stingPartyEndA, false);
            bgmTrig = false;
            messageColor = 16777215;
            
            if (!_werewolfArrived)
                scr36_MessageSet(scrString("full_party"));
            
            scr36_ChangeState(STATE_SCORE);
            phase = PHASE_SCORING;
        }
        else
        {
            scrSfx(soundText, 40);
            messageColor = 16777215;
            scr36_MessageSet(scrString("full_party_actions"));
        }
    }
    else if (totalTrouble == (TROUBLE_THRESHOLD - 1) && totalTrouble != oldTotalTrouble)
    {
        scrSfx(soundWarning, 55);
        messageColor = global.palette[9];
        scr36_MessageSet(scrString("warning"));
    }
    else if (newCard.peacekeeper && oldTotalTrouble == (TROUBLE_THRESHOLD - 1) && totalTrouble == (TROUBLE_THRESHOLD - 2))
    {
        scrSfx(soundText, 40);
        troubleWarnStreak = 0;
        messageColor = 16777215;
        scr36_MessageSet(scrString("chilled_out"));
    }
    else if (totalTrouble == (TROUBLE_THRESHOLD - 1) && totalTrouble == oldTotalTrouble)
    {
        if (!greeting)
        {
            if (troubleWarnStreak < 4)
                scrSfx(soundWarnStreak[troubleWarnStreak], 40);
            else
                scrSfx(soundWarnStreak[4], 40);
        }
        
        troubleWarnStreak++;
    }
    else if (ds_list_size(party) == (capacity[cp] - 1))
    {
        if (!greeting)
            scrSfx(soundDoorOpen, 40);
        
        messageColor = 16777215;
        
        if (!_werewolfArrived)
            scr36_MessageSet(scrString("almost_full"));
    }
    else if (!greeting)
    {
        scrSfx(soundDoorOpen, 40);
    }
    
    if (bringCounter == 0)
        greeting = false;
}
