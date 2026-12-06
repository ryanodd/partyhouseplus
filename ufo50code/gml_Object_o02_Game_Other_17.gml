SUB_INIT = 0;
SUB_SET_SCENE = 1;
SUB_TEXT = 2;
SUB_ANIMATE = 3;
STATE_DONE1 = 4;
STATE_DONE2 = 5;

if (substate == SUB_INIT)
{
    animFrame = 0;
    animState = 0;
    scrSwitchSub(SUB_SET_SCENE);
}
else if (substate == 1)
{
    if (animState == 6)
    {
        scrSwitchSub(STATE_DONE1);
        exit;
    }
    
    switch (animState)
    {
        case 0:
            animThreshold = 9;
            animText = scrStringExt("instructions_1", 0, 0, 1);
            break;
        
        case 1:
            animFrame = 21;
            animThreshold = 30;
            animText = scrStringExt("instructions_2", 0, 0, 1);
            break;
        
        case 2:
            animFrame = 10;
            animThreshold = 20;
            animText = scrStringExt("instructions_3", 0, 0, 1);
            break;
        
        case 3:
            animFrame = 31;
            animThreshold = 42;
            animText = scrStringExt("instructions_4", 0, 0, 1);
            break;
        
        case 4:
            animFrame = 43;
            animThreshold = 54;
            animText = scrStringExt("instructions_5", 0, 0, 1);
            break;
        
        case 5:
            animFrame = 55;
            animThreshold = 60;
            animText = scrStringExt("instructions_6", 0, 0, 1);
            break;
        
        case 6:
            scrSwitchSub(4);
            exit;
    }
    
    scrSwitchSub(SUB_TEXT);
    scrMessageSet(animText);
}
else if (substate == SUB_TEXT)
{
    stateCounter++;
    
    if (stateCounter >= 120)
        scrSwitchSub(SUB_ANIMATE);
    
    if (fire1pressed)
    {
        scrSwitchSub(STATE_DONE1);
        exit;
    }
}
else if (substate == SUB_ANIMATE)
{
    stateCounter++;
    
    if (stateCounter >= 14)
    {
        stateCounter = 0;
        animFrame++;
    }
    
    if (animFrame > animThreshold)
    {
        scrSwitchSub(SUB_SET_SCENE);
        animState++;
        animFrame = animThreshold;
    }
    
    if (fire1pressed)
    {
        scrSwitchSub(STATE_DONE1);
        exit;
    }
}
else if (substate == STATE_DONE1)
{
    scrTransition(-1, 30, 0, -1000, false);
    watchedTutorial = true;
    scrSaveGame(0);
    scrSwitchSub(STATE_DONE2);
}
else if (substate == STATE_DONE2)
{
    if (scrTransitionDone())
        scrSwitchState(STATE_MENU);
}
