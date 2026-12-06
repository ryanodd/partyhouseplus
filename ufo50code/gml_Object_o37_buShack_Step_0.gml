if (!verify(o37_Game))
    exit;

if (o37_Game.newMeat > 0)
{
    meat += o37_Game.newMeat;
    o37_Game.newMeat = 0;
    
    if (meat > MEAT_MAX)
        meat = MEAT_MAX;
}

o37_Game.shackMeat = meat;
o37_Game.meatAlarm = alarm[0];

if (!instance_exists(oTextBox))
{
    if (level == 0)
    {
        if (hitActivate)
        {
            scrDrawTextBoxSplit(strHit);
            hitActivate = false;
        }
        else if (activate)
        {
            scrDrawTextBoxSplit(scrString("im_parvina"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                {
                    soundText = o37_Game.soundTextParvina;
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
                if (o37_Game.ingots >= 1)
                {
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundCollectMeat, 70);
                    
                    scrDrawTextBoxOpenedSplit(scrString("heres_free_meat"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    o37_Game.ingots -= 1;
                    o37_Game.meat += 1;
                    level = 1;
                    o37_Game.shack = 1;
                    event_user(0);
                    alarm[0] = createTime;
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrString("dont_have_ingot"));
                    
                    with (oTextBox)
                    {
                        if (verify(o37_Game))
                            soundText = o37_Game.soundTextParvina;
                        
                        height = 48;
                    }
                }
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("cant_sell_meat"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextParvina;
                    
                    height = 48;
                }
            }
            
            o37_Player.canCheck = false;
            yesNoWaiting = false;
            yesNo = -1;
        }
    }
    else if (level == 1 && meat == 0)
    {
        if (hitActivate)
        {
            scrDrawTextBoxSplit(strHit);
            hitActivate = false;
        }
        else if (activate)
        {
            scrDrawTextBoxOpenedSplit(scrString("out_of_meat"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextParvina;
                
                height = 48;
            }
            
            activate = false;
            o37_Player.canCheck = false;
        }
    }
    else
    {
        if (hitActivate)
        {
            scrDrawTextBoxSplit(strHit);
            hitActivate = false;
        }
        else if (activate)
        {
            scrDrawTextBoxSplit(scrStringVal("want_to_buy_meat", 500));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                {
                    soundText = o37_Game.soundTextParvina;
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
                if (o37_Game.meat >= o37_Game.meatMax)
                {
                    scrDrawTextBoxOpenedSplit(scrString("no_space_for_meat"));
                    
                    with (oTextBox)
                        height = 48;
                }
                else if (o37_Game.drops >= 500)
                {
                    if (verify(o37_Game))
                        scrSfx(o37_Game.soundCollectMeat, 70);
                    
                    scrDrawTextBoxOpenedSplit(scrString("enjoy_the_meat"));
                    
                    with (oTextBox)
                        height = 48;
                    
                    o37_Game.drops -= 500;
                    o37_Game.meat += 1;
                    
                    if (meat >= MEAT_MAX)
                    {
                        event_user(0);
                        alarm[0] = createTime;
                    }
                    
                    meat -= 1;
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrStringVal("need_more_drops", 500 - o37_Game.drops));
                    
                    with (oTextBox)
                    {
                        if (verify(o37_Game))
                            soundText = o37_Game.soundTextParvina;
                        
                        height = 48;
                    }
                }
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("come_back_for_meat"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextParvina;
                    
                    height = 48;
                }
            }
            
            o37_Player.canCheck = false;
            yesNoWaiting = false;
            yesNo = -1;
        }
    }
}
