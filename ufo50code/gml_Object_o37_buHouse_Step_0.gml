if (!instance_exists(oTextBox))
{
    if (level < 3)
    {
        if (activate)
        {
            if (level == 0)
                scrDrawTextBoxSplit(scrStringVal("build_a_house_0", 5));
            else if (level == 1)
                scrDrawTextBoxSplit(scrStringVal("build_a_house_1", 20));
            else if (level == 2)
                scrDrawTextBoxSplit(scrStringVal("build_a_house_2", 100));
            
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
                if (level == 0)
                    n = 5;
                else if (level == 1)
                    n = 20;
                else if (level == 2)
                    n = 100;
                
                if (o37_Game.ingots >= n)
                {
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundUpgrade, 70);
                    
                    if (level == 0)
                    {
                        scrDrawTextBoxOpenedSplit(scrString("built_a_house_0"));
                        
                        with (o37_Tiramisu)
                            talk = 100;
                    }
                    else if (level == 2)
                    {
                        scrDrawTextBoxOpenedSplit(scrString("built_a_house_2"));
                        
                        with (o37_Tiramisu)
                            talk = 102;
                    }
                    else
                    {
                        scrDrawTextBoxOpenedSplit(scrString("built_a_house_1"));
                        
                        with (o37_Tiramisu)
                            talk = 102;
                    }
                    
                    with (oTextBox)
                        height = 48;
                    
                    level += 1;
                    instance_create(x + 24, y + 64 + 8, o37_HelperFriend);
                    o37_Game.ingots -= n;
                    
                    if (num == 1)
                        o37_Game.house1 = level;
                    else
                        o37_Game.house2 = level;
                    
                    o37_Game.friends += 1;
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrStringVal("need_more_ingots", n - o37_Game.ingots));
                    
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
                scrDrawTextBoxOpenedSplit(scrString("if_you_build_a_house"));
                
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
        scrDrawTextBoxSplit(scrString("new_friends_enjoy_house"));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
                soundText = o37_Game.soundTextDefault;
            
            height = 48;
        }
        
        activate = false;
    }
}
