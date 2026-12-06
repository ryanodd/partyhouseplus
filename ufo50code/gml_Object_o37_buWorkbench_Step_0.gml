if (!instance_exists(oTextBox))
{
    if (activate)
    {
        scrDrawTextBoxSplit(scrStringVal("use_workbench_to_make_ingot", 1000, 1));
        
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
            if (o37_Game.drops >= 1000)
            {
                scrSfx(o37_Game.soundCollectMoonIngot, 80);
                scrDrawTextBoxOpenedSplit(scrString("produced_ingot"));
                
                with (oTextBox)
                    height = 48;
                
                var fx = instance_create(x + 24, y + 16, o37_ItemCollect);
                fx.sprite_index = s37_MoonIngot;
                fx.depth = depth - 1;
                o37_Game.ingots += 1;
                o37_Game.drops -= 1000;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("need_more_drops", 1000 - o37_Game.drops));
                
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
            scrDrawTextBoxOpenedSplit(scrString("come_back_for_ingot"));
            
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
