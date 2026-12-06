if (global.currGameID == 14)
{
    if (specialState == 0)
    {
        quibbleTimer = 0;
        quibbleReleaseTime = rand(120, 360);
        specialState = 1;
    }
    
    if (specialState == 1)
    {
        quibbleTimer++;
        
        if (quibbleTimer >= quibbleReleaseTime)
        {
            quibbleTimer = 0;
            instance_create_depth(-32, 96, 0, o14_QuibbleTitle);
        }
    }
    
    if (substate == SUB_SELECTED)
    {
        with (o14_QuibbleTitle)
            instance_destroy();
        
        specialState = 2;
    }
}

if (global.currGameID == 11)
{
    if (specialState == 0)
    {
        scrOpenCurrFile();
        
        for (var i = 0; i < 3; i++)
            collectionEgg[i] = scrReadReal("egg" + string(i), false);
        
        menuToggle[2] = scrReadReal("p1_input", global.inputFocus - 1);
        menuToggle[3] = scrReadReal("p2_input", global.inputFocus - 1);
        scrCloseCurrFile();
        specialState = 1;
    }
}
