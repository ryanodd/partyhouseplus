if (!instance_exists(oTextBox))
{
    if (hitActivate)
    {
        scrDrawTextBoxSplit(strHit);
        hitActivate = false;
    }
    else if (activate)
    {
        if (o37_Game.tGun > 0 || o37_Game.gun > 0)
        {
            scrDrawTextBoxOpenedSplit(scrString("thanks_for_delivering"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextGropp;
                
                height = 48;
            }
            
            activate = false;
        }
        else if (o37_Game.tLetter > 0 || instance_exists(o37__Letter))
        {
            scrDrawTextBoxOpenedSplit(scrString("youre_very_kind"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextGropp;
                
                height = 48;
            }
            
            activate = false;
        }
        else
        {
            scrDrawTextBoxSplit(scrString("deliver_letter_for_me"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                {
                    soundText = o37_Game.soundTextGropp;
                    soundNavi = o37_Game.soundTextNavi;
                }
                
                yesNo = true;
                height = 48;
                callerID = other.id;
            }
            
            activate = false;
            yesNoWaiting = true;
        }
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            scrDrawTextBoxOpenedSplit(scrString("heres_the_letter"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextGropp;
                
                height = 48;
            }
            
            ob = instance_create(x + 32, y + 32, o37__Letter);
            ob.direction = rand(225, 315);
            ob.speed = 1.2;
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("okay_i_understand"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextGropp;
                
                height = 48;
            }
        }
        
        o37_Player.canCheck = false;
        yesNoWaiting = false;
        yesNo = -1;
    }
}
