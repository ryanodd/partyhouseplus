var cItem = instance_place(x, y, o37___MoonDrop);

if (verify(cItem))
{
    if (cItem.z < 12 && cItem.vacuum && verify(o37_Game) && !instance_exists(oTextBox))
    {
        var fx = instance_create(x, y - 24, o37_ItemCollect);
        fx.depth = depth - 1;
        
        if (cItem.object_index == o37__Energy)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectEnergy, 60);
            
            fx.sprite_index = s37_Energy;
            o37_Game.meatTime += 6000;
        }
        else if (cItem.object_index == o37__Meat)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectMeat, 50);
            
            fx.sprite_index = s37_Meat;
            
            if (room == rm37_Incremental)
                o37_Game.meat++;
            else
                o37_Game.tMeat++;
        }
        else if (cItem.object_index == o37__Letter)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectKeyItem, 80);
            
            fx.sprite_index = s37_iLetter;
            fx.alarm[0] = 60;
            o37_Game.tLetter++;
        }
        else if (cItem.object_index == o37__Gun)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectKeyItem, 80);
            
            fx.sprite_index = s37_iGun;
            fx.alarm[0] = 60;
            o37_Game.tGun++;
        }
        else if (cItem.object_index == o37__Gold)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectKeyItem, 80);
            
            fx.sprite_index = s37_iGold;
            fx.alarm[0] = 60;
            o37_Game.tGold++;
        }
        else if (cItem.object_index == o37__MoonIngot)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectMoonIngot, 50);
            
            fx.sprite_index = s37_MoonIngot;
            
            if (room == rm37_Incremental)
                o37_Game.ingots++;
            else
                o37_Game.tIngots++;
        }
        else if (cItem.object_index == o37__Science)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectScience, 50);
            
            fx.sprite_index = s37_Science;
            
            if (room == rm37_Incremental)
                o37_Game.science++;
            else
                o37_Game.tScience++;
        }
        else if (cItem.object_index == o37__Silk)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectSilk, 50);
            
            fx.sprite_index = s37_Silk;
            
            if (room == rm37_Incremental)
                o37_Game.silk++;
            else
                o37_Game.tSilk++;
        }
        else if (cItem.object_index == o37__Token)
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectToken, 50);
            
            fx.sprite_index = s37_Token;
            
            if (room == rm37_Incremental)
                o37_Game.tokens++;
            else
                o37_Game.tTokens++;
        }
        else
        {
            if (verify(o37_Game))
                scrSfx(o37_Game.soundCollectMoonDrop[scrChoose(0, 1, 2)], 10);
            
            if (room == rm37_Incremental)
                o37_Game.drops++;
            else
                o37_Game.tDrops++;
        }
        
        with (cItem)
            instance_destroy();
    }
}

cItem = instance_place(x, y, o37__Gear);

if (verify(cItem))
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundCollectKeyItem, 80);
    
    var fx = instance_create(x, y - 24, o37_ItemCollect);
    fx.sprite_index = s37_GearSmall;
    fx.depth = depth - 1;
    fx.alarm[0] = 60;
    
    if (verify(o37_Game))
        o37_Game.tGear++;
    
    with (cItem)
        instance_destroy();
}

cItem = instance_place(x, y, o37__ShipPart1);

if (verify(cItem))
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundCollectKeyItem, 80);
    
    var fx = instance_create(x, y - 24, o37_ItemCollect);
    fx.sprite_index = s37_ShipPartsSmall;
    fx.img = 0;
    fx.depth = depth - 1;
    fx.alarm[0] = 60;
    
    if (verify(o37_Game))
        o37_Game.tShipPart1++;
    
    with (cItem)
        instance_destroy();
}

cItem = instance_place(x, y, o37__ShipPart2);

if (verify(cItem))
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundCollectKeyItem, 80);
    
    var fx = instance_create(x, y - 24, o37_ItemCollect);
    fx.sprite_index = s37_ShipPartsSmall;
    fx.img = 1;
    fx.depth = depth - 1;
    fx.alarm[0] = 60;
    
    if (verify(o37_Game))
        o37_Game.tShipPart2++;
    
    with (cItem)
        instance_destroy();
}

cItem = instance_place(x, y, o37__ShipPart3);

if (verify(cItem))
{
    if (verify(o37_Game))
        scrSfx(o37_Game.soundCollectKeyItem, 80);
    
    var fx = instance_create(x, y - 24, o37_ItemCollect);
    fx.sprite_index = s37_ShipPartsSmall;
    fx.img = 2;
    fx.depth = depth - 1;
    fx.alarm[0] = 60;
    
    if (verify(o37_Game))
        o37_Game.tShipPart3++;
    
    with (cItem)
        instance_destroy();
}
