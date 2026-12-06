if (!instance_exists(oGame))
    exit;

if (instance_exists(oTextBox))
    exit;

if (activate)
{
    if (o12__Game.area == o12__Game.AREA_PLEASANT_HOTEL)
    {
        scrDrawTextBoxSplit(scrString("hotel_pleasant"));
        cost = 10;
    }
    else if (o12__Game.area == o12__Game.AREA_SANTONIO_HOTEL)
    {
        scrDrawTextBoxSplit(scrString("hotel_santonio"));
        cost = 20;
    }
    else if (o12__Game.area == o12__Game.AREA_HESTON_HOTEL)
    {
        scrDrawTextBoxSplit(scrString("hotel_heston"));
        cost = 60;
    }
    else if (o12__Game.area == o12__Game.AREA_AUSTER_HOTEL)
    {
        scrDrawTextBoxSplit(scrString("hotel_auster"));
        cost = 120;
    }
    else if (o12__Game.area == o12__Game.AREA_FORTJASON_HOTEL)
    {
        scrDrawTextBoxSplit(scrString("hotel_fortjason"));
        cost = 0;
    }
    else if (o12__Game.area == o12__Game.AREA_RIOVALLE_HOTEL)
    {
        scrDrawTextBoxSplit(scrString("hotel_riovalle"));
        cost = 200;
    }
    else if (o12__Game.area == o12__Game.AREA_ELPASAJE_HOTEL)
    {
        scrDrawTextBoxSplit(scrString("hotel_elpasaje"));
        cost = 0;
    }
    else if (o12__Game.area == o12__Game.AREA_ELPASAJE_HOTELGHOST)
    {
        scrDrawTextBoxSplit(scrString("hotel_elpasaje_night"));
        cost = 0;
    }
    else if (o12__Game.area == o12__Game.AREA_LAWBUCK_HOTEL)
    {
        scrDrawTextBoxSplit(scrString("hotel_lawbuck"));
        cost = 500;
    }
    else if (o12__Game.area == o12__Game.AREA_AGARTHA_HOTEL)
    {
        scrDrawTextBoxSplit(scrString("hotel_agartha"));
        cost = 1000;
    }
    else if (o12__Game.area == o12__Game.AREA_ISLANDHOUSE_INSIDE)
    {
        scrDrawTextBoxSplit(scrString("hotel_island"));
        cost = 0;
    }
    
    if (o12__Game.area != o12__Game.AREA_ELPASAJE_HOTELGHOST)
    {
        with (o12__Game)
            scrSfx(soundInteractVendor, 50);
        
        scr12_SetTextBoxYesNo(id, false);
    }
    
    activate = false;
    
    if (cost > 0)
        dispTeeth = true;
}

if (yesNoWaiting && yesNo != -1)
{
    if (yesNo == 0)
    {
        if (o12__Game.teeth >= cost)
        {
            scr12_MuteBGM();
            
            if (cost > 0)
            {
                with (o12__Game)
                    scrSfx(soundShopBuy, 60);
            }
            else
            {
                with (o12__Game)
                    scrSfx(soundMenuConfirm, 60);
            }
            
            if (o12__Game.area == o12__Game.AREA_ELPASAJE_HOTEL)
                scrDrawTextBoxOpenedSplit(scrString("hotel_elpasaje_yes"));
            else if (o12__Game.area == o12__Game.AREA_FORTJASON_HOTEL)
                scrDrawTextBoxOpenedSplit(scrString("hotel_fortjason_yes"));
            else if (o12__Game.area == o12__Game.AREA_ISLANDHOUSE_INSIDE)
                scrDrawTextBoxOpenedSplit(scrString("hotel_island_yes"));
            else
                scrDrawTextBoxOpenedSplit(scrString("hotel_generic_yes"));
            
            o12__Game.teeth -= cost;
            fadeOut = true;
        }
        else
        {
            with (o12__Game)
                scrSfx(soundMenuNope, 50);
            
            scrDrawTextBoxOpenedSplit(scrString("no_teeth"));
        }
    }
    else if (o12__Game.area == o12__Game.AREA_ELPASAJE_HOTEL)
    {
        scrDrawTextBoxOpenedSplit(scrString("hotel_elpasaje_no"));
    }
    else
    {
        scrDrawTextBoxOpenedSplit(scrString("hotel_generic_no"));
    }
    
    with (oTextBox)
        height = 48;
    
    dispTeeth = false;
    yesNoWaiting = false;
    yesNo = -1;
    exit;
}

if (fadeOut)
{
    with (oGame)
        fadeOut = true;
    
    with (o12__Game)
    {
        scrSfx(soundSleep, 80);
        scr12_PartyRest(1);
        state = GAMESTATE_HOTEL_SLEEP;
    }
    
    fadeOut = false;
}
