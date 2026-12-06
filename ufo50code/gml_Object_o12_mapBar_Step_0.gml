if (!instance_exists(oTextBox))
{
    if (activate)
    {
        with (o12__Game)
            scrSfx(soundInteractVendor, 50);
        
        cost = scr12_ItemGetVal("ROOTBEER", 1);
        
        if (o12__Game.area == o12__Game.AREA_LAWBUCK_SALOON)
        {
            scrDrawTextBoxSplit(scrStringVal("bar_01", cost));
        }
        else if (o12__Game.area == o12__Game.AREA_CLOUD9_INSIDE)
        {
            scrDrawTextBoxSplit(scrString("bar_02"));
            cost = 10000;
        }
        else
        {
            scrDrawTextBoxSplit(scrStringVal("bar_03", cost));
        }
        
        scr12_SetTextBoxYesNo(id, false);
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            with (o12__Game)
                scrSfx(soundMenuNope, 50);
            
            if (o12__Game.area == 148)
            {
                if (o12__Game.teeth < cost)
                {
                    scrDrawTextBoxOpenedSplit(scrString("bar_04"));
                }
                else if (!scr12_InvAdd("COFFEE", 2))
                {
                    scrDrawTextBoxOpenedSplit(scrString("bar_05"));
                }
                else
                {
                    scrDrawTextBoxOpenedSplit(scrString("bar_06"));
                    o12__Game.teeth -= cost;
                }
            }
            else if (o12__Game.teeth < cost)
            {
                scrDrawTextBoxOpenedSplit(scrString("bar_07"));
            }
            else if (!scr12_InvAdd("ROOTBEER", 2))
            {
                scrDrawTextBoxOpenedSplit(scrString("bar_05"));
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("bar_06"));
                o12__Game.teeth -= cost;
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("bar_09"));
        }
        
        with (oTextBox)
            height = 48;
        
        yesNoWaiting = false;
        yesNo = -1;
        exit;
    }
}
