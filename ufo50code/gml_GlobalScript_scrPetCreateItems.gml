function scrPetCreateItems()
{
    for (var i = 1; i <= global.NUM_LIBRARY_GAMES; i++)
    {
        item[i] = -4;
        itemCooldown[i] = 0;
        itemName[i] = "";
    }
    
    var n = 0;
    ITEM_HOT_TUB = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(151, 174, 0, oPet_Item);
        itemName[n] = scrString("item_hot_tub");
        
        with (item[n])
        {
            inside = false;
            mainSprite = sPet_ItemHotTub;
            altSprite = sPet_ItemHotTubOn;
            buddySprite = sPet_BuddyBath;
            sprite_index = mainSprite;
            image_speed = 0.2;
        }
    }
    
    ITEM_PAINTING = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(256, 128, 0, oPet_Item);
        itemName[n] = scrString("item_painting");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemPainting;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_TELESCOPE = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(320, 48, 0, oPet_Item);
        itemName[n] = scrString("item_telescope");
        
        with (item[n])
        {
            inside = true;
            
            if (global.libraryBG == 7 || global.libraryBG == 8)
                mainSprite = sPet_ItemTelescope2;
            else
                mainSprite = sPet_ItemTelescope;
            
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_LILY = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(16, 176, 0, oPet_ItemLily);
        itemName[n] = scrString("item_lily");
    }
    
    ITEM_STOVE = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(224, 128, 0, oPet_Item);
        itemName[n] = scrString("item_stove");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemStove;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_GOPHER = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(336, 169, 0, oPet_ItemGopher);
        itemName[n] = scrString("item_gopher");
    }
    
    ITEM_TV = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(288, 96, 0, oPet_Item);
        itemName[n] = scrString("item_tv");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemTV;
            altSprite = sPet_ItemTVOn;
            buddySprite = sPet_BuddyTV;
            sprite_index = mainSprite;
            image_speed = 0.1;
        }
    }
    
    ITEM_LX = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(256, 96, 0, oPet_Item);
        itemName[n] = scrString("item_lx");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemLx;
            altSprite = sPet_ItemLxOn;
            buddySprite = sPet_BuddyLX;
            sprite_index = mainSprite;
            image_speed = 0.1;
        }
    }
    
    ITEM_TRUNK = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(208, 16, 0, oPet_ItemTrunk);
        itemName[n] = scrString("item_trunk");
    }
    
    ITEM_TOILET = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(192, 48, 0, oPet_Item);
        itemName[n] = scrString("item_toilet");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemToilet;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_COUCH = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(256, 144, 0, oPet_Item);
        itemName[n] = scrString("item_couch");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemCouch;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_COW = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(96, 128, 0, oPet_Item);
        itemName[n] = scrString("item_cow");
        
        with (item[n])
        {
            inside = false;
            background = true;
            mainSprite = sPet_ItemCow;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0.05;
        }
    }
    
    ITEM_GUITAR = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(320, 96, 0, oPet_Item);
        itemName[n] = scrString("item_guitar");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemGuitar;
            altSprite = sPet_ItemGuitarOn;
            buddySprite = sPet_BuddyGuitar;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_DESK = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(224, 96, 0, oPet_Item);
        itemName[n] = scrString("item_desk");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemDesk;
            altSprite = sPet_ItemDeskOn;
            buddySprite = sPet_BuddyDesk;
            sprite_index = mainSprite;
            image_speed = 0.1;
        }
    }
    
    ITEM_FRUIT = ++n;
    itemName[n] = scrString("item_fruit");
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(136, 62, 0, oPet_ItemFruit);
        
        if (tree < 5)
        {
            with (item[n])
            {
                state = 2;
                timer = 0;
                vspeed = 0;
                y = 174;
                origY = y;
                canBounce = true;
                timerMax = scrIRandomRange(1, 4) * 60 * 60;
            }
        }
    }
    
    ITEM_LAMP = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(288, 48, 0, oPet_Item);
        itemName[n] = scrString("item_lamp");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemLamp;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_FLOWER = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(32, 128, 0, oPet_Item);
        itemName[n] = scrString("item_flower");
        
        with (item[n])
        {
            inside = false;
            mainSprite = sPet_ItemFlower;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_BOXES = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(288, 32, 0, oPet_Item);
        itemName[n] = scrString("item_boxes");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemBoxes;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_TUB = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(224, 48, 0, oPet_Item);
        itemName[n] = scrString("item_tub");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemTub;
            altSprite = sPet_ItemTubOn;
            buddySprite = sPet_BuddyBath;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_SPIDER = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(288, 16, 0, oPet_Item);
        itemName[n] = scrString("item_spider");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemSpider;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_BED = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(256, 48, 0, oPet_Item);
        itemName[n] = scrString("item_bed");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemBed;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_MONKEY = ++n;
    itemName[n] = scrString("item_monkey");
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(32, 80, 0, oPet_Item);
        
        if (tree < 5)
        {
            with (item[n])
            {
                x = 40;
                y = 132;
                inside = true;
                mainSprite = sPet_ItemMonkeyFence;
                altSprite = -1;
                buddySprite = -1;
                sprite_index = mainSprite;
                image_speed = 0.05;
            }
        }
        else
        {
            with (item[n])
            {
                inside = true;
                mainSprite = sPet_ItemMonkey;
                altSprite = -1;
                buddySprite = -1;
                sprite_index = mainSprite;
                image_speed = 0.05;
            }
        }
    }
    
    ITEM_GOLF_BALL = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(32, 168, 0, oPet_Item);
        itemName[n] = scrString("item_golf_ball");
        
        with (item[n])
        {
            inside = false;
            mainSprite = sPet_ItemGolfball;
            altSprite = -1;
            buddySprite = -1;
            canBounce = true;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_MIRROR = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(304, 48, 0, oPet_Item);
        itemName[n] = scrString("item_mirror");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemMirror;
            altSprite = sPet_ItemMirrorOn;
            buddySprite = sPet_BuddyMirror;
            sprite_index = mainSprite;
            image_speed = 0.05;
        }
    }
    
    ITEM_ANTS = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(272, 192, 0, oPet_Item);
        itemName[n] = scrString("item_ants");
        
        with (item[n])
        {
            inside = false;
            mainSprite = sPet_ItemAnts;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0.1;
        }
    }
    
    ITEM_JUMP_ROPE = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(240, 192, 0, oPet_Item);
        itemName[n] = scrString("item_jump_rope");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemJumpRope;
            altSprite = sPet_ItemJumpRopeOn;
            buddySprite = sPet_BuddyJumpRope;
            sprite_index = mainSprite;
            image_speed = 0;
            hasShadow = true;
            canBounce = true;
        }
    }
    
    ITEM_WATER_CAN = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(208, 176, 0, oPet_Item);
        itemName[n] = scrString("item_water_can");
        
        with (item[n])
        {
            inside = false;
            mainSprite = sPet_ItemWaterCan;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
            canBounce = true;
            hasShadow = true;
        }
    }
    
    ITEM_BUTTERFLY = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(208, 176, 0, oPet_ItemButterfly);
        itemName[n] = scrString("item_butterfly");
    }
    
    ITEM_PLANT = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(304, 128, 0, oPet_Item);
        itemName[n] = scrString("item_plant");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemPlant;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_BLENDER = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(224, 128, 0, oPet_Item);
        itemName[n] = scrString("item_blender");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemBlender;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_SUN = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(8, 8, 0, oPet_Item);
        itemName[n] = scrString("item_sun");
        
        with (item[n])
        {
            inside = false;
            mainSprite = sPet_ItemSun;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0.05;
        }
    }
    
    ITEM_PHONE = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(192, 96, 0, oPet_Item);
        itemName[n] = scrString("item_phone");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemPhone;
            altSprite = sPet_ItemPhoneOn;
            buddySprite = sPet_BuddyPhone;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_PICNIC_BLANKET = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(64, 160, 0, oPet_Item);
        itemName[n] = scrString("item_picnic_blanket");
        
        with (item[n])
        {
            inside = false;
            
            if (other.tree > 0)
                mainSprite = sPet_ItemPicnicBlanketShade;
            else
                mainSprite = sPet_ItemPicnicBlanket;
            
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_POSSUMS = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(216, 0, 0, oPet_Item);
        itemName[n] = scrString("item_possums");
        
        with (item[n])
        {
            inside = false;
            exterior = true;
            canBounce = true;
            mainSprite = sPet_ItemPossums;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0.1;
        }
    }
    
    ITEM_BOOKS = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(288, 128, 0, oPet_Item);
        itemName[n] = scrString("item_books");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemBooks;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_CALENDAR = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(208, 80, 0, oPet_Item);
        itemName[n] = scrString("item_calendar");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemCalendar;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_DIRT = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(320, 176, 0, oPet_ItemDirt);
        itemName[n] = scrString("item_dirt");
    }
    
    ITEM_SATELLITE = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(312, 10, 0, oPet_Item);
        itemName[n] = scrString("item_satellite");
        
        with (item[n])
        {
            inside = false;
            exterior = true;
            mainSprite = sPet_ItemSatellite;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_GHOST = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(272, 48, 0, oPet_ItemGhost);
        itemName[n] = scrString("item_ghost");
    }
    
    ITEM_TRAPDOOR = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(256, 16, 0, oPet_Item);
        itemName[n] = scrString("item_trapdoor");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemTrapDoor;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_RUG = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(256, 144, 0, oPet_Item);
        itemName[n] = scrString("item_rug");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemRug;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_TROPHY = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(240, 24, 0, oPet_Item);
        itemName[n] = scrString("item_trophy");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemTrophy;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_BIKE = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(224, 24, 0, oPet_Item);
        itemName[n] = scrString("item_bike");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemBike;
            altSprite = sPet_ItemBikeOn;
            buddySprite = sPet_BuddyBike;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_DINO = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(128, 96, 0, oPet_ItemDino);
        itemName[n] = scrString("item_dino");
    }
    
    ITEM_OWL = ++n;
    itemName[n] = scrString("item_owl");
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(48, 16, 0, oPet_ItemOwl);
        
        if (tree < 5)
        {
            with (item[n])
                sprite_index = sPet_ItemOwlFly;
        }
    }
    
    ITEM_FRIDGE = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(208, 128, 0, oPet_Item);
        itemName[n] = scrString("item_fridge");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemFridge;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_HAT_RACK = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(320, 136, 0, oPet_Item);
        itemName[n] = scrString("item_hat_rack");
        
        with (item[n])
        {
            inside = true;
            mainSprite = sPet_ItemHatrack;
            altSprite = sPet_ItemHatrackEmpty;
            buddySprite = sPet_BuddyHatDance;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_CATTAILS = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(0, 160, 0, oPet_Item);
        itemName[n] = scrString("item_cattails");
        
        with (item[n])
        {
            inside = false;
            mainSprite = sPet_ItemCattails;
            altSprite = -1;
            buddySprite = -1;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_CANVAS = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(55, 166, 0, oPet_Item);
        itemName[n] = scrString("item_canvas");
        
        with (item[n])
        {
            inside = false;
            hasShadow = true;
            canBounce = true;
            mainSprite = sPet_ItemCanvas;
            altSprite = sPet_ItemCanvas;
            buddySprite = sPet_BuddyPaint;
            sprite_index = mainSprite;
            image_speed = 0;
        }
    }
    
    ITEM_BIRD = ++n;
    
    if (gardenList[n])
    {
        item[n] = instance_create_depth(288, 8, 0, oPet_ItemBird);
        itemName[n] = scrString("item_bird");
    }
    
    NUM_ITEMS = n;
}
