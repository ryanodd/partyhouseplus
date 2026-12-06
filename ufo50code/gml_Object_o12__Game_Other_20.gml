var _soundText = soundIntroText;

if (substate == 0)
{
    with (oGame)
        fadeStyle = 1;
    
    scrDrawTextBoxSplit(scrString("intro_01"));
    
    with (oTextBox)
        soundText = _soundText;
    
    scrResetSpeedRun();
    substate += 1;
}
else if (substate == 1)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedSplit(scrString("intro_02"));
        
        with (oTextBox)
            soundText = _soundText;
        
        substate += 1;
    }
}
else if (substate == 2)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedSplit(scrString("intro_03"));
        
        with (oTextBox)
            soundText = _soundText;
        
        substate += 1;
    }
}
else if (substate == 3)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedSplit(scrString("intro_04"));
        
        with (oTextBox)
            soundText = _soundText;
        
        substate += 1;
    }
}
else if (substate == 4)
{
    if (!instance_exists(oTextBox))
    {
        scr12_BGM();
        scrDrawTextBoxOpenedSplit(scrString("intro_05"));
        
        with (oTextBox)
            soundText = _soundText;
        
        substate += 1;
    }
}
else if (substate == 5)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedSplit(scrString("intro_06"));
        
        with (oTextBox)
            soundText = _soundText;
        
        substate += 1;
    }
}
else if (substate == 6)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedSplit(scrString("intro_07"));
        
        with (oTextBox)
            soundText = _soundText;
        
        substate += 1;
    }
}
else if (substate == 7)
{
    if (!instance_exists(oTextBox))
    {
        with (oGame)
            fadeOut = true;
        
        substate += 1;
    }
}
else if (substate == 8)
{
    if (oGame.fadeIn)
    {
        areaX = 3264;
        substate += 1;
    }
}
else if (substate == 9)
{
    if (!oGame.fadeIn)
    {
        scrDrawTextBoxSplit(scrString("fire_00"));
        substate += 1;
    }
}
else if (substate == 10)
{
    if (!instance_exists(oTextBox))
    {
        state = 0;
        substate = 0;
    }
}
