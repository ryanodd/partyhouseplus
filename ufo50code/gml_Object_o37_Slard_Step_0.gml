if (state == 0)
{
    if (!instance_exists(oTextBox))
    {
        if (hitActivate)
        {
            scrDrawTextBoxSplit(strHit);
            hitActivate = false;
        }
        else if (activate)
        {
            scrDrawTextBoxSplit(scrString("slard_is_my_name"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                {
                    soundText = o37_Game.soundTextSlard;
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
                if (o37_Game.meat > 0)
                {
                    scrBGM(bgm37_embark);
                    
                    if (verify(o37_Game))
                        o37_Game.stateBGM = 2;
                    
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundOpenWildZone, 80);
                    
                    scrDrawTextBoxOpenedSplit(scrString("meat_wont_last_forever"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    with (o37_GunBanked)
                        instance_destroy();
                    
                    with (o37_TokenSack)
                        instance_destroy();
                    
                    state = 1;
                    canHit = false;
                    moveCount = 32;
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrString("get_some_meat_to_pass"));
                    
                    with (oTextBox)
                    {
                        if (verify(o37_Game))
                            soundText = o37_Game.soundTextSlard;
                        
                        height = 48;
                    }
                }
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("stay_here_then"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextSlard;
                    
                    height = 48;
                }
            }
            
            o37_Player.canCheck = false;
            yesNoWaiting = false;
            yesNo = -1;
        }
    }
}
else if (state == 1)
{
    sprite_index = s37_SlardWalk;
    direction = 0;
    speed = 1;
    
    if (moveCount > 0)
    {
        moveCount--;
    }
    else
    {
        state = 2;
        canHit = true;
        
        if (verify(o37_Player))
        {
            if (place_meeting(x, y, o37_Player))
                o37_Player.y = y + 24;
        }
    }
}
else if (state == 2)
{
    sprite_index = s37_Slard;
    speed = 0;
    
    if (!instance_exists(oTextBox))
    {
        if (hitActivate)
        {
            scrDrawTextBoxSplit(strHit);
            hitActivate = false;
        }
        else if (activate)
        {
            scrDrawTextBoxOpenedSplit(scrString("youre_still_here"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextSlard;
                
                height = 48;
            }
            
            activate = false;
        }
    }
}
