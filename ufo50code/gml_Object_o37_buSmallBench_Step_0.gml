level = o37_Game.benches[num];

if (!active && level > 1)
{
    alarm[0] = createTime / 360;
    alarm[1] = createTime;
    active = true;
}

if (createTime == createTimeBase && o37_Game.shopBought[3] == 1)
    createTime = createTimeStamin;

if (!instance_exists(oTextBox))
{
    if (level == 0)
    {
        if (activate)
        {
            scrDrawTextBoxSplit(scrStringVal("build_small_bench", 5));
            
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
                if (o37_Game.ingots >= 5)
                {
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundUpgrade, 70);
                    
                    scrDrawTextBoxOpenedSplit(scrString("built_small_bench"));
                    level = 1;
                    o37_Game.benches[num] = level;
                    o37_Game.ingots -= 5;
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrStringVal("need_more_ingots", 5 - o37_Game.ingots));
                    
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
                scrDrawTextBoxOpenedSplit(scrString("you_can_build_later"));
                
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
            scrDrawTextBoxSplit(scrString("assign_a_friend"));
            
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
                    
                    scrDrawTextBoxOpenedSplit(scrString("friend_now_working"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    with (instance_nearest(x + 16, y + 16, o37_HelperFriend))
                        instance_destroy();
                    
                    o37_Game.friends -= 1;
                    level = 2;
                    o37_Game.benches[num] = level;
                    active = true;
                    alarm[0] = createTime / 360;
                    alarm[1] = createTime;
                }
                else if (o37_Game.labrats > 0)
                {
                    scrDrawTextBoxOpenedSplit(scrString("friends_busy_with_research"));
                    
                    with (oTextBox)
                    {
                        if (verify(o37_Game))
                            soundText = o37_Game.soundTextDefault;
                        
                        height = 48;
                    }
                }
                else if (o37_Game.benches[0] > 0 || o37_Game.benches[1] > 0 || o37_Game.benches[2] > 0 || o37_Game.benches[3] > 0 || o37_Game.benches[4] > 0 || o37_Game.benches[5] > 0)
                {
                    scrDrawTextBoxOpenedSplit(scrString("friends_busy_with_ingots"));
                    
                    with (oTextBox)
                    {
                        if (verify(o37_Game))
                            soundText = o37_Game.soundTextDefault;
                        
                        height = 48;
                    }
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrString("dont_have_friends"));
                    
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
                scrDrawTextBoxOpenedSplit(scrString("come_back_to_assign_friend"));
                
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
    else if (level == 2)
    {
        if (activate)
        {
            scrDrawTextBoxSplit(scrString("ask_friend_to_stop"));
            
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
                scrDrawTextBoxOpenedSplit(scrString("they_left_bench"));
                instance_create(x + 16, y + 16, o37_HelperFriend);
                o37_Game.friends += 1;
                level = 1;
                o37_Game.benches[num] = level;
                active = false;
                hammerToggle = 0;
                alarm[0] = -1;
                alarm[1] = -1;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("they_will_keep_making_ingots"));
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
