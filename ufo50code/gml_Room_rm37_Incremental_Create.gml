scrInitRoom();

if (!instance_exists(o37_Game))
{
    instance_create(room_width + 16, 0, o37_Game);
}
else if (o37_Game.state == -1)
{
    set_xview(768);
}
else
{
    with (oGame)
        fadeIn = true;
    
    if (!verify(o37_Player))
        instance_create(400, 192, o37_Player);
}

with (o37_Game)
{
    for (n = 0; n < plants; n++)
    {
        j = floor(n / 10);
        i = n - (j * 10);
        instance_create(144 + (i * 16), 128 + (j * 16), o37_Plant);
    }
    
    for (i = 0; i < friends; i++)
        instance_create(192, 480, o37_HelperFriend);
    
    for (i = 0; i < labrats; i++)
        instance_create(680, 456, o37_HelperLab);
    
    if (spider || tSpider)
    {
        instance_create(400, 400, o37_Unktomi);
        spider = true;
    }
    
    n = 48;
    
    if (shipPart1)
    {
        ob = instance_create(560, n, o37_ShipPart);
        ob.sprite_index = s37_ShipPart1;
        ob.shipPartNum = 1;
        n += 32;
    }
    
    if (shipPart2)
    {
        ob = instance_create(560, n, o37_ShipPart);
        ob.sprite_index = s37_ShipPart2;
        ob.shipPartNum = 2;
        n += 32;
    }
    
    if (shipPart3)
    {
        ob = instance_create(560, n, o37_ShipPart);
        ob.sprite_index = s37_ShipPart3;
        ob.shipPartNum = 3;
        n += 32;
    }
    
    if (shopBought[5] == 1)
        instance_create(688, 128, o37_ShipFuel);
    
    if (gun)
        instance_create(432, 112, o37_GunBanked);
    
    if (tokens)
        instance_create(336, 144, o37_TokenSack);
    
    if (gold)
        instance_create(656, 112, o37_GoldStatue);
    
    if (shopBought[1] == 1)
        instance_create(240, 64, o37_FertBag);
    
    if (shopBought[3] == 1)
        instance_create(240, 544, o37_StaminPills);
}
