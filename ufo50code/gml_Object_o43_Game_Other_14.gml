if (subState == 0)
{
    subState = 1;
    shownTutorial = true;
    instructionsTimer = 0;
    scrTransition(15, 32, 0, -20, true);
    var coach = instance_create(194, 104, o43_CoachCutscene);
    
    with (coach)
        image_speed = 0.1;
    
    with (o43_Bumper)
        visible = true;
    
    with (o43_Bumper2)
        visible = true;
    
    with (o43_Draftable)
    {
        if (y <= 120)
            instance_destroy();
    }
    
    if (instance_number(o43_Draftable) <= 2)
    {
        var newChar = instance_create(304, 172, o43_Draftable);
        
        if (verify(newChar))
        {
            newChar.sprite_index = chars[athlete[3]][SPRITE];
            newChar.image_speed = 0;
            newChar.image_index = 0;
            newChar.image_xscale = -1;
        }
        
        newChar = instance_create(336, 172, o43_Draftable);
        
        if (verify(newChar))
        {
            newChar.sprite_index = chars[athlete[4]][SPRITE];
            newChar.image_speed = 0;
            newChar.image_index = 0;
            newChar.image_xscale = -1;
        }
    }
    
    inputPlayer = 1;
    scrMessageSet("");
    extraMessage = "";
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        stateTimer++;
        
        if (stateTimer >= 32)
        {
            stateTimer = 0;
            subState = 2;
        }
    }
}

if (subState == 2)
{
    subState = 3;
    d = 0;
    dialogue[0] = scrString("tutorial_1");
    extra[0] = "";
    dialogue[1] = scrString("tutorial_2");
    extra[1] = "";
    dialogue[2] = scrString("tutorial_3");
    extra[2] = "";
    dialogue[3] = scrString("tutorial_4");
    extra[3] = scrString("tutorial_extra_4");
    dialogue[4] = scrString("tutorial_5");
    extra[4] = scrString("tutorial_extra_5");
    dialogue[5] = scrString("tutorial_6");
    extra[5] = scrString("tutorial_extra_6");
    dialogue[6] = scrStringVal("tutorial_7", POINT_GOAL);
    extra[6] = "";
}

if (subState == 3)
{
    scrSfxLoop(soundDialogue, 70);
    subState = 4;
    scrMessageSet(dialogue[d]);
    scrMessageInsertBreaks(176);
    extraMessage = extra[d];
    stateTimer = 0;
    
    with (o43_CoachCutscene)
    {
        sprite_index = s43_CoachTalking;
        image_speed = 0.1;
    }
    
    with (o43_Draftable)
        special = false;
}

if (subState == 4)
{
    if (textMessagePos >= textMessageLength)
    {
        mute(soundDialogue);
        stateTimer++;
        
        if (stateTimer >= 64)
        {
            with (o43_CoachCutscene)
            {
                sprite_index = s43_Coach;
                image_speed = 0.1;
            }
        }
    }
    
    if (d == 3 && textMessagePos >= textMessageLength)
    {
        with (o43_Draftable)
            special = true;
    }
    
    if (fire2pressed && textMessagePos < textMessageLength)
    {
        mute(soundDialogue);
        textMessagePos = textMessageLength;
    }
    else if (fire2pressed)
    {
        d++;
        
        if (global.numPlayers != 1 && (d == 1 || d == 2))
            d = 3;
        
        if (d <= 6)
            subState = 3;
        else
            subState = 5;
    }
    else if (fire1pressed)
    {
        mute(soundDialogue);
        subState = 5;
    }
}

if (subState == 5)
{
    subState = 6;
    scrMessageSet("");
    mute(soundDialogue);
    dialogue = false;
    
    with (o43_CoachCutscene)
    {
        sprite_index = s43_Coach;
        image_speed = 0.1;
    }
    
    scrTransition(15, 32, 0, -20, false);
}

if (subState == 6)
{
    if (scrTransitionDone())
    {
        with (o43_CoachCutscene)
            instance_destroy();
        
        futureState = STATE_MATCH_SETUP;
    }
}
