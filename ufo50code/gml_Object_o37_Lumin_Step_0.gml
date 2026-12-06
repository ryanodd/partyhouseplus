if (!instance_exists(oTextBox))
{
    if (hitActivate)
    {
        scrDrawTextBoxSplit(strHit);
        hitActivate = false;
    }
    else if (activate)
    {
        scrDrawTextBoxSplit(scrString("i_am_lumin"));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
            {
                soundText = o37_Game.soundTextLumin;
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
            o37_Game.state = 2;
            o37_Game.msg = -1;
            
            with (oTextBox)
                instance_destroy();
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("not_a_fan_of_science"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextLumin;
                
                height = 48;
            }
        }
        
        o37_Player.canCheck = false;
        yesNoWaiting = false;
        yesNo = -1;
    }
}
