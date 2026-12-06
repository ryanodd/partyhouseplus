if (!instance_exists(oTextBox))
{
    if (activate)
    {
        cost = 0;
        var numDead = 0;
        
        for (var i = 0; i < o12__Game.numPlayers; i++)
        {
            if (o12__Game.party[i].hp < 1)
            {
                numDead++;
                
                if (o12__Game.party[i].type == 8)
                    cost += (10 * o12__Game.party[i].level);
                else
                    cost += (20 * o12__Game.party[i].level);
            }
        }
        
        if (numDead > 0)
        {
            with (o12__Game)
                scrSfx(soundInteractVendor, 50);
            
            scrDrawTextBoxSplit(scrStringVal("priest_revive_01", cost));
            scr12_SetTextBoxYesNo(id, false);
        }
        else
        {
            scrDrawTextBoxSplit(scrString("npc_revive_02"));
        }
        
        activate = false;
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            if (o12__Game.teeth >= cost)
            {
                with (o12__Game)
                    scrSfx(soundRevive, 60);
                
                o12__Game.teeth -= cost;
                scrDrawTextBoxOpenedSplit(scrString("npc_revive_03"));
                
                with (oTextBox)
                    height = 48;
                
                for (var i = 0; i < o12__Game.numPlayers; i++)
                {
                    if (o12__Game.party[i].hp < 1)
                        o12__Game.party[i].hp = 1;
                }
            }
            else
            {
                with (o12__Game)
                    scrSfx(soundMenuNope, 50);
                
                scrDrawTextBoxOpenedSplit(scrString("priest_revive_02"));
                
                with (oTextBox)
                    height = 48;
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("npc_revive_04"));
            
            with (oTextBox)
                height = 48;
        }
        
        yesNoWaiting = false;
        yesNo = -1;
        exit;
    }
}
