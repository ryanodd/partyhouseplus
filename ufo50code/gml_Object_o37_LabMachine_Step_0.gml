if (!instance_exists(oTextBox))
{
    if (level == 0)
    {
        if (activate)
        {
            scrDrawTextBoxSplit(scrString("missing_a_gear"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextDefault;
                
                height = 48;
            }
            
            activate = false;
        }
    }
    else if (level == 1)
    {
        if (activate)
        {
            scrDrawTextBoxSplit(scrString("assign_to_research"));
            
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
                if (o37_Game.friends > 0)
                {
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundAssignHelper, 70);
                    
                    scrDrawTextBoxOpenedSplit(scrString("now_doing_research"));
                    
                    with (instance_nearest(x + 24, y + 56, o37_HelperFriend))
                        instance_destroy();
                    
                    instance_create(x + 24, y + 56, o37_HelperLab);
                    o37_Game.friends -= 1;
                    o37_Game.labrats += 1;
                }
                else if (o37_Game.benches[0] > 1 || o37_Game.benches[1] > 1 || o37_Game.benches[2] > 1 || o37_Game.benches[3] > 1 || o37_Game.benches[4] > 1 || o37_Game.benches[5] > 1)
                {
                    scrDrawTextBoxOpenedSplit(scrString("friends_busy_with_ingots"));
                }
                else if (o37_Game.labrats > 0)
                {
                    scrDrawTextBoxOpenedSplit(scrString("friends_busy_with_research"));
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrString("dont_have_friends"));
                }
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("assign_to_research_later"));
            }
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextDefault;
                
                height = 48;
            }
            
            o37_Player.canCheck = false;
            yesNoWaiting = false;
            yesNo = -1;
        }
    }
}
