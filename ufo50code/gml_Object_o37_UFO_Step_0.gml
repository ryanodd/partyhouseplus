if (!verify(oGame))
    exit;

if (state == 1)
{
    if (vspeed > -8)
        vspeed -= 0.1;
    
    if (y < (camera_get_view_y(view_get_camera(0)) - 64))
    {
        with (oGame)
            fadeOut = true;
        
        instance_destroy();
    }
}

if (!instance_exists(oTextBox))
{
    if (level == 0)
    {
        if (o37_Game.shipPart1 && o37_Game.shipPart2 && o37_Game.shipPart3)
        {
            if (activate)
            {
                scrDrawTextBoxSplit(scrString("ufo_all_parts"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                    {
                        soundText = o37_Game.soundTextDefault;
                        soundNavi = o37_Game.soundTextNavi;
                    }
                    
                    yesNo = true;
                    height = 48;
                    callerID = other.id;
                }
                
                activate = false;
                yesNoWaiting = true;
            }
            
            if (yesNoWaiting && yesNo != -1)
            {
                if (yesNo == 0)
                {
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundUFOFix, 80);
                    
                    level = 1;
                    img = 1;
                    alarm[0] = -1;
                    o37_Game.ufo = 1;
                    
                    with (o37_ShipPart)
                        instance_destroy();
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrString("ufo_why_wait"));
                    
                    with (oTextBox)
                    {
                        if (verify(o37_Game))
                            soundText = o37_Game.soundTextDefault;
                        
                        height = 48;
                    }
                }
                
                o37_Player.canCheck = false;
                yesNoWaiting = false;
                yesNo = -1;
            }
        }
        else if (o37_Game.shipPart1 || o37_Game.shipPart2 || o37_Game.shipPart3)
        {
            n = 3;
            
            if (o37_Game.shipPart1)
                n -= 1;
            
            if (o37_Game.shipPart2)
                n -= 1;
            
            if (o37_Game.shipPart3)
                n -= 1;
            
            if (activate)
            {
                if (n == 1)
                    scrDrawTextBoxOpenedSplit(scrString("ufo_one_more_part"));
                else
                    scrDrawTextBoxOpenedSplit(scrString("ufo_need_two_parts"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextDefault;
                    
                    height = 48;
                }
                
                activate = false;
            }
        }
        else if (activate)
        {
            scrDrawTextBoxSplit(scrString("ufo_broken"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextDefault;
                
                height = 48;
            }
            
            activate = false;
            o37_Player.canCheck = false;
        }
    }
    else if (level == 1)
    {
        if (o37_Game.shopBought[5] == 1)
        {
            if (activate)
            {
                scrDrawTextBoxSplit(scrString("ufo_all_set"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                    {
                        soundText = o37_Game.soundTextDefault;
                        soundNavi = o37_Game.soundTextNavi;
                    }
                    
                    yesNo = true;
                    height = 48;
                    callerID = other.id;
                }
                
                activate = false;
                yesNoWaiting = true;
            }
            
            if (yesNoWaiting && yesNo != -1)
            {
                if (yesNo == 0)
                {
                    muteBGM();
                    
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundUFOLaunch, 80);
                    
                    level = 2;
                    img = 2;
                    state = 1;
                    alarm[0] = -1;
                    
                    with (o37_Player)
                    {
                        state = 103;
                        visible = false;
                    }
                    
                    with (o37_GoldStatue)
                        instance_destroy();
                    
                    with (o37_ShipFuel)
                        instance_destroy();
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrString("ufo_why_wait"));
                    
                    with (oTextBox)
                    {
                        if (verify(o37_Game))
                            soundText = o37_Game.soundTextDefault;
                        
                        height = 48;
                    }
                }
                
                o37_Player.canCheck = false;
                yesNoWaiting = false;
                yesNo = -1;
            }
        }
        else if (activate)
        {
            scrDrawTextBoxSplit(scrString("ufo_need_fuel"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextDefault;
                
                height = 48;
            }
            
            activate = false;
            o37_Player.canCheck = false;
        }
    }
}
