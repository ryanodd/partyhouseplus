if (!instance_exists(oGame))
    exit;

if (state == 0)
{
    if (!oGame.fadeIn)
    {
        sprite_index = s12_cutEndCitadel2;
        shakeCount = 1;
        miscCount = 120;
        state = 1;
        alarm[0] = 1;
    }
}
else if (state == 1)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
        
        if (miscCount == 0)
            instance_create(x - 16, y + 32, o12_cutHorsesFour2);
    }
}
else if (state == 2)
{
    if (miscCount > 0)
    {
        miscCount -= 1;
        
        if (miscCount == 0)
        {
            with (o12__Game)
                scr12_BGM(true);
            
            scrDrawTextBoxSplit(scrString("ending_00a"));
            state = 3;
        }
    }
}
else if (state == 3)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        state = 4;
    }
}
else if (state == 4)
{
    if (oGame.fadeIn)
    {
        set_view(528, 832);
        state = 5;
    }
}
else if (state == 5)
{
    if (!oGame.fadeIn)
    {
        scrDrawTextBoxOpenedSplit(scrString("ending_00b"));
        state = 6;
    }
}
else if (state == 6)
{
    if (!instance_exists(oTextBox))
    {
        scrDrawTextBoxOpenedSplit(scrString("ending_00c"));
        state = 7;
    }
}
else if (state == 7)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        o12__Game.substate = 8;
        state = 8;
    }
}
