if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (o12__Game.story >= 22)
        {
            scrDrawTextBoxSplit(scrString("stable_01"));
            activate = false;
            exit;
        }
        else if (o12__Game.rideHorse > 0)
        {
            scrDrawTextBoxSplit(scrString("stable_02"));
            activate = false;
            exit;
        }
        else
        {
            with (o12__Game)
                scrSfx(soundInteractVendor, 50);
            
            if (o12__Game.area == 88)
            {
                cost = 500;
                scrDrawTextBoxSplit(scrStringVal("stable_03", cost));
            }
            else if (o12__Game.area == 45)
            {
                cost = 200;
                scrDrawTextBoxSplit(scrStringVal("stable_03", cost));
            }
            else
            {
                cost = 100;
                scrDrawTextBoxSplit(scrStringVal("stable_03", cost));
            }
            
            scr12_SetTextBoxYesNo(id, false);
            activate = false;
            yesNoWaiting = true;
        }
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            if (o12__Game.teeth >= cost)
            {
                with (o12__Game)
                    scrSfx(soundShopBuy, 60);
                
                scrDrawTextBoxOpenedSplit(scrString("stable_04"));
                o12__Game.teeth -= cost;
                o12__Game.rideHorse = o12__Game.HORSE_RENTED;
            }
            else
            {
                with (o12__Game)
                    scrSfx(soundMenuNope, 50);
                
                scrDrawTextBoxOpenedSplit(scrString("bar_07"));
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("stable_05"));
        }
        
        with (oTextBox)
            height = 48;
        
        yesNoWaiting = false;
        yesNo = -1;
        exit;
    }
}
