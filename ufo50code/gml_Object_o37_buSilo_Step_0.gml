if (!instance_exists(oTextBox))
{
    if (level == 0)
    {
        if (activate)
        {
            scrDrawTextBoxSplit(scrStringVal("build_a_silo", 50));
            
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
                if (o37_Game.ingots >= 50)
                {
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundUpgrade, 70);
                    
                    scrDrawTextBoxOpenedSplit(scrString("built_silo"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    with (o37_Tiramisu)
                        talk = 101;
                    
                    o37_Game.ingots -= 50;
                    level = 1;
                    
                    if (num == 1)
                        o37_Game.silo1 = 1;
                    else
                        o37_Game.silo2 = 1;
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrStringVal("need_more_ingots", 50 - o37_Game.ingots));
                    
                    with (oTextBox)
                    {
                        if (verify(o37_Game))
                            soundText = o37_Game.soundTextDefault;
                        
                        height = 48;
                    }
                }
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("silo_unbuilt"));
                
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
    else if (level == 1)
    {
        if (activate)
        {
            if (o37_Game.shopBought[2] == 1)
            {
                scrDrawTextBoxSplit(scrStringVal("upgrade_silo", 200));
                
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
            else
            {
                scrDrawTextBoxSplit(scrString("its_a_silo"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextDefault;
                    
                    height = 48;
                }
                
                activate = false;
            }
        }
        
        if (yesNoWaiting && yesNo != -1)
        {
            if (yesNo == 0)
            {
                if (o37_Game.ingots >= 200)
                {
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundUpgrade, 70);
                    
                    scrDrawTextBoxOpenedSplit(scrString("upgraded_silo"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    with (o37_Tiramisu)
                        talk = 102;
                    
                    o37_Game.ingots -= 200;
                    level = 2;
                    
                    if (num == 1)
                        o37_Game.silo1 = 2;
                    else
                        o37_Game.silo2 = 2;
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrStringVal("need_more_ingots", 200 - o37_Game.ingots));
                    
                    with (oTextBox)
                    {
                        if (verify(o37_Game))
                            soundText = o37_Game.soundTextDefault;
                        
                        height = 48;
                    }
                }
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("silo_un_upgraded"));
                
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
        scrDrawTextBoxSplit(scrString("fully_upgraded_silo"));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
                soundText = o37_Game.soundTextDefault;
            
            height = 48;
        }
        
        o37_Player.canCheck = false;
        activate = false;
    }
}
