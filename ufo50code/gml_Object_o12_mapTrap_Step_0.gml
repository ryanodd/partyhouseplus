if (activate)
{
    if (!instance_exists(oTextBox))
    {
        scr12_StartBattle();
        
        if (permanent)
        {
            active = false;
            activate = false;
        }
        else
        {
            instance_destroy();
        }
    }
}
else if (active)
{
    target = o12__Game.party[0];
    
    if (instance_exists(target))
    {
        if (target.moveTimer == 1 || target.moveTimer == 0)
        {
            obj = instance_place(x, y, o12__Game.party[0]);
            
            if (instance_exists(obj) && o12__Game.state == 0)
            {
                with (o12_Player)
                {
                    if (type > 8)
                        type = origType;
                }
                
                if (o12__Game.rideHorse == o12__Game.HORSE_RENTED_RIDING)
                {
                    o12__Game.rideHorse = o12__Game.HORSE_RENTED;
                    o12__Game.rideHorseToggle = false;
                }
                
                o12__Game.battleType = battleNum;
                o12__Game.battleCanRun = false;
                scrDrawTextBoxSplit(scrString("trap_01"));
                activate = true;
            }
        }
    }
}
else if (!place_meeting(x, y, o12__Game.party[0]))
{
    active = true;
}
