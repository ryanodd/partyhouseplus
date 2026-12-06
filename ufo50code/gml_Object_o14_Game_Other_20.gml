if (substate == 0)
{
    substate = 1;
    scrBGM(bgm14_news);
    scrTransition(13, 16, global.palette[16], -1, 1);
    
    with (o14_Hand)
        visible = false;
    
    set_view(768, 0);
    newsIndex = -1;
    newsHeadline = "";
    newsBody = "";
    newsImage = false;
    newsImage = 0;
    newsPlayer = -1;
    metaTrigger = false;
    
    for (var i = 0; i < 3; i++)
    {
        if (!ai[i] && bet[i] == 1990)
            metaTrigger = true;
    }
}

if (substate == 1)
{
    substate = 2;
    newsIndex++;
    
    if (!is_array(thugActions) || newsIndex >= array_length(thugActions))
    {
        if (newsEventToReport)
        {
            newsEventToReport = false;
            
            if (eventType == EVENT_METEOR)
            {
                newsHeadline = scrString("meteor_head");
                newsBody = scrString("meteor_body");
                newsSprite = s14_NewsImages;
                newsImage = 2;
                newsWidth = 336;
                newsPlayer = -1;
            }
            else if (eventType == EVENT_GARBAGE)
            {
                newsHeadline = scrString("garbage_head");
                newsBody = scrString("garbage_body");
                newsSprite = s14_NewsImages;
                newsImage = 3;
                newsWidth = 336;
                newsPlayer = -1;
            }
            else if (eventType == EVENT_POLLUTION)
            {
                newsHeadline = scrString("pollution_head");
                newsBody = scrString("pollution_body");
                newsSprite = s14_NewsImages;
                newsImage = 4;
                newsWidth = 336;
                newsPlayer = -1;
            }
        }
        else if (metaTrigger)
        {
            metaTrigger = false;
            newsHeadline = scrStringManual("game_meta_message_14_headline", 0);
            newsBody = scrStringManual("game_meta_message_14_body", 0);
            newsSprite = s14_NewsImages;
            newsImage = 0;
            newsWidth = 336;
            newsPlayer = -1;
        }
        else
        {
            newsHeadline = scrString("pre_race_head");
            newsBody = "";
            newsSprite = s14_NewsImages;
            newsImage = 0;
            newsWidth = 336;
            newsPlayer = -1;
        }
    }
    else
    {
        var tPlayer = thugActions[newsIndex][THUG_PLAYER];
        var tAction = thugActions[newsIndex][THUG_ACTION];
        var tQuibble = thugActions[newsIndex][THUG_QUIBBLE];
        var redundant = false;
        var uniqueCode = tAction + (10 * tQuibble);
        var i = newsIndex - 1;
        
        while (i >= 0)
        {
            if (uniqueCode == (thugActions[i][THUG_ACTION] + (thugActions[i][THUG_QUIBBLE] * 10)))
                redundant = true;
            
            i--;
        }
        
        var wasCaught = false;
        
        if (tAction != THUG_GUARD && tAction != THUG_LITTER)
        {
            for (i = 0; i < array_length(thugActions); i++)
            {
                if (thugActions[i][THUG_QUIBBLE] == tQuibble && thugActions[i][THUG_ACTION] == THUG_GUARD)
                    wasCaught = true;
            }
        }
        
        if (wasCaught)
        {
            cash[tPlayer] -= FINE[tAction];
            
            if (cash[tPlayer] < 0)
                cash[tPlayer] = 0;
            
            if (tAction == THUG_ROIDS)
                newsHeadline = scrStringVal("caught_steroids", name[tPlayer], currQ[tQuibble].name);
            else if (tAction == THUG_LITTER)
                newsHeadline = scrStringVal("caught_litter", name[tPlayer], currQ[tQuibble].name);
            else if (tAction == THUG_CRIPPLE)
                newsHeadline = scrStringVal("caught_cripple", name[tPlayer], currQ[tQuibble].name);
            else if (tAction == THUG_DRUGS)
                newsHeadline = scrStringVal("caught_drug", name[tPlayer], currQ[tQuibble].name);
            else if (tAction == THUG_POISON)
                newsHeadline = scrStringVal("caught_poison", name[tPlayer], currQ[tQuibble].name);
            
            newsBody = scrStringExt("caught_fined", FINE[tAction], 0, 0);
            newsSprite = s14_Portrait;
            newsImage = portrait[tPlayer];
            newsPlayer = tPlayer;
            newsWidth = 336;
        }
        else if (!redundant && tAction != THUG_GUARD && tAction != THUG_POISON && tAction != THUG_LITTER)
        {
            if (tAction == THUG_ROIDS)
            {
                newsHeadline = scrStringExt("steroids_head", currQ[tQuibble].name, 0, 0);
                newsBody = scrString("steroids_body");
                currQ[tQuibble].roids = true;
            }
            else if (tAction == THUG_CRIPPLE)
            {
                newsHeadline = scrStringExt("cripple_head", currQ[tQuibble].name, 0, 0);
                newsBody = scrString("cripple_body");
                currQ[tQuibble].cripple = true;
            }
            else if (tAction == THUG_DRUGS)
            {
                newsHeadline = scrStringExt("drug_head", currQ[tQuibble].name, 0, 0);
                newsBody = scrString("drug_body");
                currQ[tQuibble].drugs = true;
            }
            
            newsSprite = 100;
            newsImage = tQuibble;
            newsWidth = 336;
            newsPlayer = -1;
        }
        else
        {
            if (tAction == THUG_ROIDS)
                currQ[tQuibble].roids++;
            
            if (tAction == THUG_LITTER)
                currQ[tQuibble].litter++;
            
            if (tAction == THUG_CRIPPLE)
                currQ[tQuibble].cripple++;
            
            if (tAction == THUG_DRUGS)
                currQ[tQuibble].drugs++;
            
            if (tAction == THUG_POISON)
                currQ[tQuibble].poison++;
            
            substate = 1;
        }
    }
}

if (substate == 2)
{
    scrSfxLoop(sfx_speak_loop00, 70);
    
    with (o14_NewsAnchor)
        image_speed = 0.2;
    
    scrMessageSet(newsHeadline);
    scrMessageInsertBreaks(newsWidth);
    substate = 3;
}

if (substate == 3)
{
    if (fire2pressed)
    {
        scrMessageSet(newsBody);
        scrMessageInsertBreaks(newsWidth);
        textMessagePos = textMessageLength;
        substate = 6;
        fire2pressed = false;
    }
    else if (textMessagePos >= textMessageLength)
    {
        substate = 4;
    }
}

if (substate == 4)
{
    scrMessageSet(newsBody);
    scrMessageInsertBreaks(newsWidth);
    substate = 5;
}

if (substate == 5)
{
    if (fire2pressed)
    {
        scrMessageSet(newsBody);
        scrMessageInsertBreaks(newsWidth);
        textMessagePos = textMessageLength;
        substate = 6;
        fire2pressed = false;
    }
    else if (textMessagePos >= textMessageLength)
    {
        substate = 6;
    }
}

if (substate == 6)
{
    mute(sfx_speak_loop00);
    
    with (o14_NewsAnchor)
    {
        image_speed = 0;
        image_index = 3;
    }
    
    if (fire2pressed && !newsEventToReport && (!is_array(thugActions) || newsIndex >= array_length(thugActions)))
        substate = 7;
    else if (fire2pressed)
        substate = 1;
}

if (substate == 7)
{
    muteBGM();
    scrSfx(sfx_transition01, 50);
    scrTransition(8, 32, 0, -1, 0);
    substate = 8;
}

if (substate == 8)
{
    if (scrTransitionDone())
        scr14_ChangeState(STATE_RACE);
}
