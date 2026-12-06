if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (o18__Game.playerType == 0)
            scrDrawTextBoxSplit(scrString("sister_interact"));
        else
            scrDrawTextBoxSplit(scrString("brother_interact"));
        
        with (oTextBox)
        {
            soundText = sfx_text_loop00a;
            soundNavi = sfx_navi01;
            yesNo = true;
            height = scr18_GetTextHeight();
        }
        
        oTextBox.callerID = id;
        activate = false;
        yesNoWaiting = true;
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        scrInputClear();
        
        if (yesNo == 0)
        {
            if (o18__Game.playerType == 0)
                scrDrawTextBoxOpenedSplit(scrString("sister_yes"));
            else
                scrDrawTextBoxOpenedSplit(scrString("brother_yes"));
            
            with (oTextBox)
            {
                soundText = sfx_text_loop00a;
                height = scr18_GetTextHeight();
            }
            
            if (o18__Game.playerType == 0)
                o18__Game.playerType = 1;
            else
                o18__Game.playerType = 0;
            
            with (o18_Player)
            {
                if (sprite_index == s18_PlayerStandU)
                    sprite_index = s18_Player2StandU;
                else if (sprite_index == s18_PlayerStandD)
                    sprite_index = s18_Player2StandD;
                else if (sprite_index == s18_PlayerStandL)
                    sprite_index = s18_Player2StandL;
                else if (sprite_index == s18_PlayerStandR)
                    sprite_index = s18_Player2StandR;
                else if (sprite_index == s18_Player2StandU)
                    sprite_index = s18_PlayerStandU;
                else if (sprite_index == s18_Player2StandD)
                    sprite_index = s18_PlayerStandD;
                else if (sprite_index == s18_Player2StandL)
                    sprite_index = s18_PlayerStandL;
                else if (sprite_index == s18_Player2StandR)
                    sprite_index = s18_PlayerStandR;
            }
            
            scrSaveGame(0);
        }
        else
        {
            if (o18__Game.playerType == 0)
                scrDrawTextBoxOpenedSplit(scrString("sister_no"));
            else
                scrDrawTextBoxOpenedSplit(scrString("brother_no"));
            
            with (oTextBox)
            {
                soundText = sfx_text_loop00a;
                height = scr18_GetTextHeight();
            }
        }
        
        yesNoWaiting = false;
        yesNo = -1;
    }
}

if (o18__Game.playerType == 0)
    sprite_index = s18_Player2StandD;
else
    sprite_index = s18_PlayerStandD;
