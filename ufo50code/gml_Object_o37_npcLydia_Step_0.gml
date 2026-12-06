if (!instance_exists(oTextBox))
{
    if (hitActivate)
    {
        scrDrawTextBoxSplit(strHit);
        mad = true;
        hitActivate = false;
    }
    else if (mad)
    {
        if (activate)
        {
            scrDrawTextBoxSplit(strHit);
            activate = false;
        }
    }
    else if (activate)
    {
        if (instance_exists(o37__envLChest))
        {
            scrDrawTextBoxSplit(scrString("open_a_chest"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextLydia;
                
                height = 48;
            }
            
            activate = false;
        }
        else
        {
            scrDrawTextBoxSplit(scrStringVal("play_guessing_game", 1));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                {
                    soundText = o37_Game.soundTextLydia;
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
            if (o37_Game.tTokens > 0)
            {
                scrDrawTextBoxOpenedSplit(scrString("thank_you_open_a_chest"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextLydia;
                    
                    height = 48;
                }
                
                for (i = 0; i < 6; i++)
                    treasureOrdered[i] = i;
                
                for (i = 0; i < 200; i++)
                {
                    n = rand(0, 5);
                    m = rand(0, 5);
                    k = treasureOrdered[n];
                    treasureOrdered[n] = treasureOrdered[m];
                    treasureOrdered[m] = k;
                }
                
                var t = 0;
                
                for (j = 0; j < 2; j++)
                {
                    for (i = 0; i < 3; i++)
                    {
                        obj = instance_create(3568 + (i * 64), 3328 + (j * 64), o37__envLChest);
                        obj.treasure = treasureOrdered[t];
                        t++;
                    }
                }
                
                o37_Game.tTokens -= 1;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("need_tokens_to_play", 1));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextLydia;
                    
                    height = 48;
                }
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("alright_come_back_later"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextLydia;
                
                height = 48;
            }
        }
        
        o37_Player.canCheck = false;
        yesNoWaiting = false;
        yesNo = -1;
    }
}
