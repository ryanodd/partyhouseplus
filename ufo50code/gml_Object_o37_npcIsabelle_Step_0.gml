if (!instance_exists(oTextBox))
{
    if (hitActivate)
    {
        scrDrawTextBoxSplit(strHit);
        hitActivate = false;
    }
    else if (activate)
    {
        var numShipParts = 0;
        
        if (o37_Game.shipPart1 == 1)
            numShipParts += 1;
        
        if (o37_Game.shipPart2 == 1)
            numShipParts += 1;
        
        if (o37_Game.shipPart3 == 1)
            numShipParts += 1;
        
        if (o37_Game.gold)
            scrDrawTextBoxSplit(scrString("defeated_nozzlo"));
        else if (numShipParts > 2)
            scrDrawTextBoxSplit(scrString("got_all_ship_parts"));
        else if (numShipParts > 1)
            scrDrawTextBoxSplit(scrString("need_one_more_part"));
        else if (numShipParts > 0)
            scrDrawTextBoxSplit(scrString("got_first_part"));
        else if (o37_Game.gear)
            scrDrawTextBoxSplit(scrString("doing_research_now"));
        else
            scrDrawTextBoxSplit(scrString("crashed_again"));
        
        with (oTextBox)
            height = 48;
        
        activate = false;
    }
}
