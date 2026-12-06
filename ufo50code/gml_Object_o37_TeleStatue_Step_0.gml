if (o37_Game.teleporter[n] == 1)
    image_speed = 0.1;

if (!instance_exists(oTextBox))
{
    if (activate)
    {
        var numTeleporters = 0;
        
        for (i = 0; i < 4; i++)
        {
            if (o37_Game.teleporter[i] == 1)
                numTeleporters += 1;
        }
        
        if (o37_Game.teleporter[n] == 1)
        {
            if (numTeleporters > 1)
                scrDrawTextBoxSplit(scrString("step_in_to_use"));
            else
                scrDrawTextBoxSplit(scrString("activate_another_teleporter_first"));
            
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
            if (numTeleporters == 0)
                scrDrawTextBoxSplit(scrString("activate_this_teleporter_for_1"));
            else if (numTeleporters == 1)
                scrDrawTextBoxSplit(scrStringVal("activate_this_teleporter", 5));
            else if (numTeleporters == 2)
                scrDrawTextBoxSplit(scrStringVal("activate_this_teleporter", 10));
            else if (numTeleporters == 3)
                scrDrawTextBoxSplit(scrStringVal("activate_this_teleporter", 15));
            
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
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            var numTeleporters = 0;
            
            for (i = 0; i < 4; i++)
            {
                if (o37_Game.teleporter[i] == 1)
                    numTeleporters += 1;
            }
            
            var price = 1;
            
            if (numTeleporters == 1)
                price = 5;
            else if (numTeleporters == 2)
                price = 10;
            else if (numTeleporters == 3)
                price = 15;
            
            if (o37_Game.tTokens >= price)
            {
                if (verify(o37_Game))
                    scrSfx(o37_Game.soundTeleporterActivate, 70);
                
                numTeleporters += 1;
                
                if (numTeleporters > 1)
                    scrDrawTextBoxOpenedSplit(scrString("step_in_to_use"));
                else
                    scrDrawTextBoxOpenedSplit(scrString("activate_another_teleporter_first"));
                
                with (oTextBox)
                    height = 48;
                
                o37_Game.teleporter[n] = 1;
                o37_Game.tTokens -= price;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("not_enough_tokens_my_friend"));
                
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
