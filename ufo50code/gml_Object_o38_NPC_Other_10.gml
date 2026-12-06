type = TYPE_CENTERED;
img = 0;
respondToSelection = false;

for (var i = 0; i < 4; i++)
{
    text[i] = "";
    chrNum[i] = 0;
    stPart[i] = "";
}

for (var i = 0; i < 10; i++)
{
    item[i] = -1;
    price[i] = 0;
    itemAvailable[i] = false;
}

priceDefault[ITEM_PSYCHO_BEAM] = 300;
priceDefault[ITEM_MIRROR_SLASH] = 100;
priceDefault[ITEM_HOMING_MISSILES] = 250;
priceDefault[ITEM_LASER_SHOT] = 150;
priceDefault[ITEM_FUEL_LEECHER] = 250;
priceDefault[ITEM_WING_BOOTS] = 100;
priceDefault[ITEM_ASSIST_SHOT] = 200;
priceDefault[ITEM_PHANTOM_FIRE] = 150;
priceDefault[ITEM_CRAWL_BOMBS] = 250;
priceDefault[ITEM_SNIPE_SHOT] = 300;
priceDefault[ITEM_FRIENDSHIP_BRACELET] = 400;
priceDefault[ITEM_STAR_MAGNET] = 200;
priceDefault[ITEM_LEGENDARY_ARMOR] = 800;
priceDefault[ITEM_TALISMAN] = 150;
priceDefault[ITEM_COMPASS] = 100;
priceDefault[ITEM_COIN_BOOSTER] = 200;
priceDefault[ITEM_KEY] = 0;
priceDefault[ITEM_SCROLL] = 0;
priceDefault[ITEM_HEALTH_EXTEND] = 150;
priceDefault[ITEM_FUEL_EXTEND] = 150;
priceDefault[ITEM_GUM_PACK] = 100;
priceDefault[ITEM_MONEY_BAG] = 0;
priceDefault[ITEM_FUEL_REFILL_NORMAL] = 100;
priceDefault[ITEM_FUEL_REFILL_BIG] = 250;

switch (num)
{
    case 0:
        type = TYPE_CENTERED;
        img = 0;
        respondToSelection = true;
        var _textBefore = scrStringSplit("npc_" + string(num) + "_before", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        var _textAfter = scrStringSplit("npc_" + string(num) + "_after", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        text = scr38_StrComp(_textBefore, _textAfter);
        
        repeat (3)
            scr38_NpcItemSet(ITEM_FRIENDSHIP_BRACELET, ITEM_STAR_MAGNET, ITEM_LEGENDARY_ARMOR, ITEM_TALISMAN, ITEM_COMPASS, ITEM_COIN_BOOSTER, ITEM_HEALTH_EXTEND, ITEM_FUEL_EXTEND, ITEM_GUM_PACK, ITEM_FUEL_REFILL_BIG);
        
        scr38_NpcItemSet(ITEM_PSYCHO_BEAM, ITEM_MIRROR_SLASH, ITEM_HOMING_MISSILES, ITEM_LASER_SHOT, ITEM_FUEL_LEECHER, ITEM_WING_BOOTS, ITEM_ASSIST_SHOT, ITEM_PHANTOM_FIRE, ITEM_CRAWL_BOMBS, ITEM_SNIPE_SHOT, ITEM_HEALTH_EXTEND, ITEM_FUEL_EXTEND, ITEM_GUM_PACK, ITEM_FUEL_REFILL_BIG);
        break;
    
    case 1:
        type = TYPE_CENTERED;
        img = 2;
        respondToSelection = true;
        var _textBefore = scrStringSplit("npc_" + string(num) + "_before", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        var _textAfter = scrStringSplit("npc_" + string(num) + "_after", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        text = scr38_StrComp(_textBefore, _textAfter);
        
        repeat (3)
            scr38_NpcItemSet(ITEM_PSYCHO_BEAM, ITEM_MIRROR_SLASH, ITEM_HOMING_MISSILES, ITEM_LASER_SHOT, ITEM_FUEL_LEECHER);
        
        scr38_NpcItemSet(ITEM_WING_BOOTS, ITEM_ASSIST_SHOT, ITEM_PHANTOM_FIRE, ITEM_CRAWL_BOMBS, ITEM_SNIPE_SHOT, ITEM_FUEL_REFILL_NORMAL, ITEM_FUEL_REFILL_BIG);
        break;
    
    case 2:
        type = TYPE_CENTERED;
        img = 1;
        respondToSelection = true;
        var _textBefore = scrStringSplit("npc_" + string(num) + "_before", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        var _textAfter = scrStringSplit("npc_" + string(num) + "_after", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        text = scr38_StrComp(_textBefore, _textAfter);
        
        repeat (3)
            scr38_NpcItemSet(ITEM_WING_BOOTS, ITEM_ASSIST_SHOT, ITEM_PHANTOM_FIRE, ITEM_CRAWL_BOMBS, ITEM_SNIPE_SHOT);
        
        scr38_NpcItemSet(ITEM_PSYCHO_BEAM, ITEM_MIRROR_SLASH, ITEM_HOMING_MISSILES, ITEM_LASER_SHOT, ITEM_FUEL_LEECHER, ITEM_FUEL_REFILL_NORMAL, ITEM_FUEL_REFILL_BIG);
        break;
    
    case 3:
        type = TYPE_CENTERED;
        img = 3;
        respondToSelection = true;
        var _textBefore = scrStringSplit("npc_" + string(num) + "_before", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        var _textAfter = scrStringSplit("npc_" + string(num) + "_after", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        text = scr38_StrComp(_textBefore, _textAfter);
        scr38_NpcItemSet(ITEM_GUM_PACK);
        scr38_NpcItemSet(ITEM_HEALTH_EXTEND);
        
        with (o38_Door)
        {
            if (num == 2 && global.g38_level != 14)
            {
                sprite_index = s38_DoorFairy;
                
                if (instance_exists(o38_Mas))
                {
                    o38_Mas.xDoorFairy = x;
                    o38_Mas.yDoorFairy = y;
                }
            }
        }
        
        break;
    
    case 4:
        type = TYPE_CENTERED;
        img = 7;
        respondToSelection = true;
        var _textBefore = scrStringSplit("npc_" + string(num) + "_before", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        var _textAfter = scrStringSplit("npc_" + string(num) + "_after", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        text = scr38_StrComp(_textBefore, _textAfter);
        
        repeat (9)
            scr38_NpcItemSet(ITEM_PSYCHO_BEAM, ITEM_MIRROR_SLASH, ITEM_HOMING_MISSILES, ITEM_LASER_SHOT, ITEM_FUEL_LEECHER, ITEM_WING_BOOTS, ITEM_ASSIST_SHOT, ITEM_PHANTOM_FIRE, ITEM_CRAWL_BOMBS, ITEM_SNIPE_SHOT, ITEM_FRIENDSHIP_BRACELET, ITEM_STAR_MAGNET, ITEM_LEGENDARY_ARMOR, ITEM_TALISMAN, ITEM_COMPASS, ITEM_COIN_BOOSTER, ITEM_HEALTH_EXTEND, ITEM_FUEL_EXTEND, ITEM_GUM_PACK, ITEM_FUEL_REFILL_NORMAL, ITEM_FUEL_REFILL_BIG);
        
        for (var i = 0; i < itemTot; i++)
        {
            price[i] *= 1.1;
            price[i] = min(price[i], 999);
        }
        
        break;
    
    case 5:
        type = TYPE_CENTERED;
        img = 4;
        respondToSelection = true;
        var sageString;
        
        if (global.g38_level == 1)
        {
            sagePath = scrChoose(0, 1);
            
            if (sagePath == 0)
                sageString = scrString("sage_location_1");
            else
                sageString = scrString("sage_location_2");
        }
        else if (global.g38_level == 3)
        {
            sagePath = scrChoose(0, 1);
            
            if (sagePath == 0)
                sageString = scrString("sage_location_3");
            else
                sageString = scrString("sage_location_4");
        }
        else if (global.g38_level == 5)
        {
            sagePath = scrChoose(1, 2);
            
            if (sagePath == 1)
                sageString = scrString("sage_location_4");
            else
                sageString = scrString("sage_location_5");
        }
        else
        {
            sagePath = 0;
            sageString = scrString("sage_location_6");
        }
        
        var _textBefore = scrStringSplit("npc_" + string(num) + "_before", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        var _textAfter = string_line_breaks(scrStringVal("npc_" + string(num) + "_after", sageString), TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        text = scr38_StrComp(_textBefore, _textAfter);
        scr38_NpcItemSet(ITEM_SCROLL);
        break;
    
    case 6:
        type = TYPE_CENTERED;
        img = 4;
        break;
    
    case 7:
        type = TYPE_CENTERED;
        img = 4;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        break;
    
    case 8:
        type = TYPE_CENTERED;
        img = 6;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        roomDoor = collision_rectangle(x, y, x + 384, y + 216, o38_DoorZoom, 0, 0);
        
        with (roomDoor)
        {
            image_index = 1;
            active = false;
        }
        
        break;
    
    case 9:
        type = TYPE_CENTERED;
        img = 6;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        roomDoor = collision_rectangle(x, y, x + 384, y + 216, o38_DoorZoom, 0, 0);
        
        with (roomDoor)
        {
            image_index = 1;
            active = false;
        }
        
        break;
    
    case 10:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 11:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 12:
        type = TYPE_SIDE;
        img = 2;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 13:
        type = TYPE_SIDE;
        img = 2;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 14:
        type = TYPE_SIDE;
        img = 1;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 20:
        type = TYPE_CENTERED;
        img = 5;
        respondToSelection = true;
        var _textBefore = scrStringSplit("npc_" + string(num) + "_before", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        var _textAfter = scrStringSplit("npc_" + string(num) + "_after", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
        text = scr38_StrComp(_textBefore, _textAfter);
        scr38_NpcItemSet(ITEM_FRIENDSHIP_BRACELET);
        price[0] = 100;
        break;
    
    case 21:
        type = TYPE_SIDE;
        img = 2;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 22:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 30:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 31:
        type = TYPE_CENTERED;
        img = 5;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 32:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 33:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 34:
        type = TYPE_CENTERED;
        img = 5;
        respondToSelection = true;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_PSYCHO_BEAM, ITEM_MIRROR_SLASH, ITEM_HOMING_MISSILES, ITEM_LASER_SHOT, ITEM_FUEL_LEECHER);
        scr38_NpcItemSet(ITEM_WING_BOOTS, ITEM_ASSIST_SHOT, ITEM_PHANTOM_FIRE, ITEM_CRAWL_BOMBS, ITEM_SNIPE_SHOT);
        scr38_NpcItemSet(ITEM_FRIENDSHIP_BRACELET, ITEM_STAR_MAGNET, ITEM_LEGENDARY_ARMOR, ITEM_TALISMAN, ITEM_COMPASS, ITEM_COIN_BOOSTER);
        price[0] = 0;
        price[1] = 0;
        price[2] = 0;
        break;
    
    case 40:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 41:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 42:
        type = TYPE_CENTERED;
        img = 5;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 43:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        break;
    
    case 44:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 50:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_LEGENDARY_ARMOR);
        price[0] = 0;
        break;
    
    case 51:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 52:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 53:
        type = TYPE_CENTERED;
        img = 5;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 60:
        break;
    
    case 61:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 62:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 70:
        break;
    
    case 71:
        type = TYPE_SIDE;
        img = 0;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
    
    case 72:
        type = TYPE_CENTERED;
        img = 5;
        text = scrStringSplit("npc_" + string(num), TEXT_CHARS, TEXT_LINES);
        scr38_NpcItemSet(ITEM_FUEL_REFILL_NORMAL);
        price[0] = 0;
        break;
}

event_user(2);

for (var i = 0; i < 4; i++)
    stLength[i] = string_length(text[i]);

for (var i = 0; i < itemTot; i++)
{
    stPrice[i] = string_format(price[i], 3, 0);
    stPrice[i] = string_replace_all(stPrice[i], " ", "0");
}

if (type == TYPE_SIDE)
{
    var wall = instance_create(x + 240, y + 176, oBlockSq);
    wall.image_xscale = 5;
    wall.visible = false;
    
    for (var i = 0; i < 5; i++)
        scr38_lvGenTileAdd(bg38_UFO_II, 0, 0, 16, 16, x + 240 + (16 * i), y + 176, 90);
}
