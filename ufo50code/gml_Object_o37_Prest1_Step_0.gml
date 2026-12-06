if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (o37_Game.canPrestUp && o37_Game.prest1 < 5)
        {
            scrDrawTextBoxSplit(scrStringVal("upgrade_productivity", o37_Game.prest1));
            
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
        else if (o37_Game.canPrestUp && o37_Game.prest1 > 4)
        {
            scrDrawTextBoxSplit(scrStringVal("productivity_maxed", o37_Game.prest1));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextDefault;
                
                height = 48;
            }
            
            activate = false;
        }
        else
        {
            scrDrawTextBoxSplit(scrStringVal("no_productivity_upgrades", o37_Game.prest1));
            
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
            if (verify(o37_Game))
                scrSfx(o37_Game.soundUpgrade, 70);
            
            scrDrawTextBoxOpenedSplit(scrStringVal("upgraded_productivity", level + 1));
            
            with (oTextBox)
                height = 48;
            
            level += 1;
            o37_Game.prest1 = level;
            o37_Game.canPrestUp = false;
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("i_understand"));
            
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
