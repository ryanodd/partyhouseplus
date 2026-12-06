if (!instance_exists(oGame))
    exit;

if (instance_exists(oTextBox))
    exit;

if (activate)
{
    with (o12__Game)
        scrSfx(soundInteractVendor, 50);
    
    scrDrawTextBoxSplit(scrString("island_mom_01"));
    scr12_SetTextBoxYesNo(id, false);
}

if (yesNoWaiting && yesNo != -1)
{
    if (yesNo == 0)
    {
        scr12_MuteBGM();
        
        with (o12__Game)
            scrSfx(soundMenuConfirm, 60);
        
        scrDrawTextBoxOpenedSplit(scrString("island_mom_02"));
        fadeOut = true;
    }
    else
    {
        scrDrawTextBoxOpenedSplit(scrString("island_mom_03"));
    }
    
    with (oTextBox)
        height = 48;
    
    yesNoWaiting = false;
    yesNo = -1;
    exit;
}

if (fadeOut)
{
    oGame.fadeOut = true;
    
    with (o12__Game)
    {
        scrSfx(soundSleep, 80);
        scr12_PartyRest(1);
        state = GAMESTATE_HOTEL_SLEEP;
    }
    
    fadeOut = false;
}
