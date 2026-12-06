if (!instance_exists(oTextBox))
{
    if (activate)
    {
        scrDrawTextBoxSplit(scrStringVal("turn_ingots_into_science", 100, 20));
        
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
            if (o37_Game.ingots >= 100)
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("produced_science", 20));
                
                with (oTextBox)
                    height = 48;
                
                var ob = instance_create(x + 24, y + 16, o37_ItemCollect);
                ob.sprite_index = s37_Science;
                ob.depth = depth - 1;
                o37_Game.science += 20;
                o37_Game.ingots -= 100;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("need_more_ingots", 100 - o37_Game.ingots));
                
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
            scrDrawTextBoxOpenedSplit(scrString("come_back_for_science"));
            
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
