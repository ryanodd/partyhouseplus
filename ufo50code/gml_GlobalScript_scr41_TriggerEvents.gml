function scr41_TriggerEvents()
{
    if (!verify(o41_Mini))
        exit;
    
    if (global.mmHP < global.mmHPmax || global.mmHPmax > 3)
        eventTracker[EVENT_FIRST_DAMAGE] = true;
    
    if (room == rm41_Regular && maxHomeRoom == rm41_Regular)
    {
        maxChatActive = false;
        
        if (verify(o41_Max))
        {
            if (abs(o41_Max.x - o41_Mini.x) >= 24)
            {
                if (o41_Mini.x > o41_Max.x)
                {
                    o41_Mini.faceDirection = LEFT;
                    o41_Max.faceDirection = RIGHT;
                }
                else
                {
                    o41_Mini.faceDirection = RIGHT;
                    o41_Max.faceDirection = LEFT;
                }
                
                maxHomeRoom = MAX_DEFAULT_ROOM;
                maxHomeDir = MAX_DEFAULT_DIR;
                maxHomeX = MAX_DEFAULT_X;
                maxHomeY = MAX_DEFAULT_Y;
                scr41_LoadCutScene(CUT_MAX_DIED);
            }
        }
    }
    
    with (o41_Max)
        talkActive = false;
    
    if (maxChatActive && !eventTracker[EVENT_MAX_CHAT_1] && room == rm41_Small && !global.mmUpgrades[UP_SMELL] && !eventTracker[EVENT_KING_EXPAND])
    {
        if (verify(o41_Max))
        {
            if (o41_Mini.onGround && collision_rectangle(o41_Max.bbox_left - 32, o41_Max.bbox_top - 16, o41_Max.bbox_right + 32, o41_Max.bbox_bottom, o41_Mini, false, true) && o41_Max.mode == o41_Max.STOP && o41_Max.x == MAX_DEFAULT_X && o41_Max.y == MAX_DEFAULT_Y)
            {
                o41_Max.talkActive = true;
                
                if (pressUp)
                {
                    if (o41_Mini.x > o41_Max.x)
                    {
                        o41_Mini.faceDirection = LEFT;
                        o41_Max.faceDirection = RIGHT;
                    }
                    else
                    {
                        o41_Mini.faceDirection = RIGHT;
                        o41_Max.faceDirection = LEFT;
                    }
                    
                    o41_Max.mode = o41_Max.STOP;
                    o41_Max.deltaX = 0;
                    o41_Max.deltaY = 0;
                    scr41_LoadCutScene(CUT_MAX_CHAT_1);
                    eventTracker[EVENT_MAX_CHAT_1] = true;
                    maxChatActive = false;
                }
            }
        }
    }
    
    if (maxChatActive && room == rm41_Small && eventTracker[EVENT_KING_EXPAND] && !eventTracker[EVENT_MAX_FLED] && point_distance(o41_Mini.x, o41_Mini.y, 3328, 3824) <= 120)
    {
        if (verify(o41_Max))
        {
            if (o41_Mini.onGround && collision_rectangle(o41_Max.bbox_left - 32, o41_Max.bbox_top - 16, o41_Max.bbox_right + 32, o41_Max.bbox_bottom, o41_Mini, false, true) && o41_Max.mode == o41_Max.STOP && o41_Max.x == MAX_DEFAULT_X && o41_Max.y == MAX_DEFAULT_Y)
            {
                o41_Max.talkActive = true;
                
                if (pressUp)
                {
                    if (o41_Mini.x > o41_Max.x)
                    {
                        o41_Mini.faceDirection = LEFT;
                        o41_Max.faceDirection = RIGHT;
                    }
                    else
                    {
                        o41_Mini.faceDirection = RIGHT;
                        o41_Max.faceDirection = LEFT;
                    }
                    
                    o41_Max.mode = o41_Max.STOP;
                    o41_Max.deltaX = 0;
                    o41_Max.deltaY = 0;
                    scr41_LoadCutScene(CUT_MAX_FLED);
                    eventTracker[EVENT_MAX_FLED] = true;
                    maxChatActive = false;
                }
            }
        }
    }
    
    if (!global.mmUpgrades[UP_SMELL] && eventTracker[EVENT_TALK_TO_WILLIAM] && scr41_GetLevel() == LEVEL_SMALL)
    {
        with (o41_Max)
            itchy = true;
    }
    
    if (maxChatActive && !eventTracker[EVENT_MAX_CHAT_2] && !global.mmUpgrades[UP_SMELL] && eventTracker[EVENT_TALK_TO_WILLIAM] && scr41_GetLevel() == LEVEL_SMALL)
    {
        if (verify(o41_Max))
        {
            if (o41_Mini.onGround && collision_rectangle(o41_Max.bbox_left - 32, o41_Max.bbox_top - 16, o41_Max.bbox_right + 32, o41_Max.bbox_bottom, o41_Mini, false, true) && o41_Max.mode == o41_Max.STOP && o41_Max.x == MAX_DEFAULT_X && o41_Max.y == MAX_DEFAULT_Y)
            {
                o41_Max.talkActive = true;
                
                if (pressUp)
                {
                    if (o41_Mini.x > o41_Max.x)
                    {
                        o41_Mini.faceDirection = LEFT;
                        o41_Max.faceDirection = RIGHT;
                    }
                    else
                    {
                        o41_Mini.faceDirection = RIGHT;
                        o41_Max.faceDirection = LEFT;
                    }
                    
                    o41_Max.mode = o41_Max.STOP;
                    o41_Max.deltaX = 0;
                    o41_Max.deltaY = 0;
                    scr41_LoadCutScene(CUT_MAX_CHAT_2);
                    eventTracker[EVENT_MAX_CHAT_2] = true;
                    maxChatActive = false;
                }
            }
        }
    }
    
    if (maxChatActive && !global.mmUpgrades[UP_SMELL] && global.mmUpgrades[UP_SUPERSHRINK] && scr41_GetLevel() == LEVEL_SMALL)
    {
        var maxOnScreen = false;
        
        with (o41_Max)
            maxOnScreen = scrOnScreenMargin(-48, 0);
        
        if (maxOnScreen)
        {
            if (eventTracker[EVENT_FLEAS_MET] && !eventTracker[EVENT_FLEAS_DEFEATED])
            {
                eventTracker[EVENT_FLEAS_MET] = false;
                scr41_LoadCutScene(CUT_MAX_CHAT_3);
                maxChatActive = false;
            }
            else if (eventTracker[EVENT_FLEAS_DEFEATED])
            {
                global.mmUpgrades[UP_SMELL] = true;
                scr41_LoadCutScene(CUT_MAX_CHAT_4);
                maxChatActive = false;
                
                with (o41_Max)
                    dontFly = true;
            }
        }
    }
    
    if (room == rm41_Micro && global.mmObjUnder.type == o41_Max)
    {
        eventTracker[EVENT_FLEAS_MET] = true;
        
        if (instance_number(o41_Flea) == 0)
            eventTracker[EVENT_FLEAS_DEFEATED] = true;
    }
    
    if (maxChatActive && global.mmUpgrades[UP_ARMOR] && !eventTracker[EVENT_MAX_CHAT_ARMOR] && scr41_GetLevel() != LEVEL_REGULAR)
    {
        if (verify(o41_Max))
        {
            if (o41_Mini.onGround && collision_rectangle(o41_Max.bbox_left - 32, o41_Max.bbox_top - 16, o41_Max.bbox_right + 32, o41_Max.bbox_bottom + 8, o41_Mini, false, true))
            {
                o41_Max.talkActive = true;
                
                if (pressUp)
                {
                    if (o41_Mini.x > o41_Max.x)
                    {
                        o41_Mini.faceDirection = LEFT;
                        o41_Max.faceDirection = RIGHT;
                    }
                    else
                    {
                        o41_Mini.faceDirection = RIGHT;
                        o41_Max.faceDirection = LEFT;
                    }
                    
                    o41_Max.mode = o41_Max.STOP;
                    o41_Max.deltaX = 0;
                    o41_Max.deltaY = 0;
                    scr41_LoadCutScene(CUT_MAX_CHAT_5);
                    eventTracker[EVENT_MAX_CHAT_ARMOR] = true;
                    maxChatActive = false;
                }
            }
        }
    }
    
    if (maxChatActive && global.mmUpgrades[UP_WINGS] && !eventTracker[EVENT_MAX_CHAT_WINGS] && scr41_GetLevel() != LEVEL_REGULAR)
    {
        if (verify(o41_Max))
        {
            if (o41_Mini.onGround && collision_rectangle(o41_Max.bbox_left - 32, o41_Max.bbox_top - 16, o41_Max.bbox_right + 32, o41_Max.bbox_bottom + 8, o41_Mini, false, true))
            {
                o41_Max.talkActive = true;
                
                if (pressUp)
                {
                    if (o41_Mini.x > o41_Max.x)
                    {
                        o41_Mini.faceDirection = LEFT;
                        o41_Max.faceDirection = RIGHT;
                    }
                    else
                    {
                        o41_Mini.faceDirection = RIGHT;
                        o41_Max.faceDirection = LEFT;
                    }
                    
                    o41_Max.mode = o41_Max.STOP;
                    o41_Max.deltaX = 0;
                    o41_Max.deltaY = 0;
                    scr41_LoadCutScene(CUT_MAX_CHAT_6);
                    eventTracker[EVENT_MAX_CHAT_WINGS] = true;
                    maxChatActive = false;
                }
            }
        }
    }
    
    if (maxChatActive && room == rm41_Small)
    {
        if (verify(o41_Max))
        {
            if (o41_Mini.onGround && collision_rectangle(o41_Max.bbox_left - 32, o41_Max.bbox_top - 16, o41_Max.bbox_right + 32, o41_Max.bbox_bottom, o41_Mini, false, true) && o41_Max.mode == o41_Max.STOP && o41_Max.x == MAX_DEFAULT_X && o41_Max.y == MAX_DEFAULT_Y)
            {
                o41_Max.talkActive = true;
                
                if (pressUp)
                {
                    if (o41_Mini.x > o41_Max.x)
                    {
                        o41_Mini.faceDirection = LEFT;
                        o41_Max.faceDirection = RIGHT;
                    }
                    else
                    {
                        o41_Mini.faceDirection = RIGHT;
                        o41_Max.faceDirection = LEFT;
                    }
                    
                    o41_Max.mode = o41_Max.STOP;
                    o41_Max.deltaX = 0;
                    o41_Max.deltaY = 0;
                    eventTracker[EVENT_MAX_CHAT_TIP]++;
                    
                    if (eventTracker[EVENT_MAX_CHAT_TIP] > 8)
                        eventTracker[EVENT_MAX_CHAT_TIP] = 1;
                    
                    scr41_LoadCutScene(CUT_MAX_CHAT_TIP);
                    maxChatActive = false;
                }
            }
        }
    }
    
    if (room == rm41_Regular)
    {
        if (openTheDoor)
        {
            if (timeInRoom == 32)
            {
                mute(soundEarthquake);
                scrSfx(soundDoorOpen, 80);
                openTheDoor = false;
                
                with (o41_Door)
                {
                    image_index = 1;
                    depth = 10;
                    var wall = collision_point(x + 24, y + 32, oJPlat___Wall, 0, 0);
                    
                    with (wall)
                        instance_destroy();
                    
                    var plat = collision_point(252, 140, oJPlat____Floor, 0, 0);
                    
                    with (plat)
                        instance_destroy();
                }
            }
        }
    }
    
    if (room == rm41_Regular && eventTracker[EVENT_DOOR_OPENED])
    {
        if (o41_Mini.x > 264)
            futureState = STATE_DOOR_REGULAR;
    }
    
    if (room == rm41_SmallDoorknob && prevRoom == rm41_Small && timeInRoom == 2)
    {
        if (global.mmObj.explosive || global.mmStoreObj[0].explosive || global.mmStoreObj[1].explosive || global.mmObj.nuclear || global.mmStoreObj[0].nuclear || global.mmStoreObj[1].nuclear)
        {
            with (o41_RoyalGuard)
            {
                if (x <= 160)
                    image_speed = 0.1;
            }
            
            scr41_LoadCutScene(CUT_CONFISCATE_EXPLOSIVES);
        }
    }
    
    if (room == rm41_SmallDoorknob && kingChatActive && verify(o41_KingMittens))
    {
        if (o41_KingMittens.canTalk && o41_Mini.x > 560)
        {
            kingChatActive = false;
            global.mmNPC = o41_KingMittens;
            
            with (o41_Mini)
                faceDirection = RIGHT;
            
            with (o41_GearFace)
                faceDirection = RIGHT;
            
            scr41_LoadCutScene(-1);
        }
    }
    
    if (room == rm41_SmallDoorknob && kingChatActive && verify(o41_KingMittensB) && !eventTracker[EVENT_DOOR_OPENED])
    {
        if (o41_KingMittensB.canTalk && o41_Mini.x > 560)
        {
            kingChatActive = false;
            global.mmNPC = o41_KingMittensB;
            
            with (o41_Mini)
                faceDirection = RIGHT;
            
            scr41_LoadCutScene(-1);
        }
    }
    
    if (room == rm41_SmallDoorknob && instance_number(o41_GearWall) == 0 && !kingChatActive && !verify(global.mmNPC) && !eventTracker[EVENT_BEAT_GEARFACE])
    {
        var alternate = 0;
        
        for (var i = 0; i < 7; i++)
        {
            var newGear = instance_create(640, 48 + (i * 16), o41_GearWall);
            
            with (newGear)
            {
                image_speed = 0.1;
                image_index = alternate;
            }
            
            alternate = !alternate;
        }
    }
    
    if (screenShake && room == rm41_Small)
    {
        if (atomX == 4 && atomY == 4 && !eventTracker[EVENT_SNOW_GLOBE] && screenShake == 1)
        {
            eventTracker[EVENT_SNOW_GLOBE] = true;
            screenShake = 90;
        }
        else if (instance_number(o41_SnowFX) == 0 && eventTracker[EVENT_SNOW_GLOBE] && screenShake == 45)
        {
            mute(soundObjectHeavy);
            scrSfx(soundSnowGlobeActivate, 80);
            instance_create(3408, 3408, o41_SnowFX);
        }
        else if (instance_number(o41_AngelAwake) == 0 && eventTracker[EVENT_SNOW_GLOBE] && screenShake == 1)
        {
            var ang = instance_create(3576, 3456, o41_AngelAwake);
            instance_create(3440, 3552, o41_Cloud);
            instance_create(3456, 3616, o41_Cloud);
            instance_create(3472, 3680, o41_Cloud);
            instance_create(3648, 3680, o41_Cloud);
            instance_create(3664, 3616, o41_Cloud);
            instance_create(3680, 3552, o41_Cloud);
        }
    }
    
    if (!eventTracker[EVENT_LEARN_ABOUT_DUST_MITES] && room == rm41_Micro && global.mmObjUnder.type == o41_DustBunny4a)
        eventTracker[EVENT_LEARN_ABOUT_DUST_MITES] = true;
    
    if (eventTracker[EVENT_LEARN_ABOUT_DUST_MITES] && !eventTracker[EVENT_REMOVED_MITES] && !eventTracker[EVENT_ALFIE_FREAKOUT] && room == rm41_SmallDustVillage)
    {
        if (verify(o41_Mini) && verify(o41_DustBunny4a))
        {
            if (point_distance(o41_Mini.x, o41_Mini.y, o41_DustBunny4a.x, o41_DustBunny4a.y) <= 32)
            {
                eventTracker[EVENT_ALFIE_FREAKOUT] = true;
                global.mmNPC = o41_DustBunny4a.id;
                scr41_LoadCutScene(-1);
            }
        }
    }
    
    if (!eventTracker[EVENT_REMOVED_MITES] && room == rm41_Micro && global.mmObjUnder.type == o41_DustBunny4a && instance_number(o41_DustMite) == 0)
        eventTracker[EVENT_REMOVED_MITES] = true;
    
    if (eventTracker[EVENT_CREATED_NEW_DUST_BUNNY] && !eventTracker[EVENT_LEFT_NEW_DUST_BUNNY] && room != rm41_SmallDustVillage)
        eventTracker[EVENT_LEFT_NEW_DUST_BUNNY] = true;
    
    if (!eventTracker[EVENT_CLEAR_SILVERFISH] && room == rm41_BookInterior && instance_number(o41_SilverFish) == 0 && instance_number(o41_SilverEgg) == 0)
        eventTracker[EVENT_CLEAR_SILVERFISH] = true;
    
    if (!eventTracker[EVENT_KING_EXPAND] && ((global.mmStars >= (KING_PRICE * (2/3)) && eventTracker[EVENT_LEARNED_ABOUT_BASE_BUILDING]) || eventTracker[EVENT_MET_KING]))
    {
        if (global.mmObj.type != o41_Max && global.mmStoreObj[0].type != o41_Max && global.mmStoreObj[1].type != o41_Max && !instance_exists(o41_Max))
        {
            eventTracker[EVENT_KING_EXPAND] = true;
            MAX_DEFAULT_X = 3328;
            MAX_DEFAULT_Y = 3827;
            MAX_DEFAULT_ROOM = rm41_Small;
            MAX_DEFAULT_DIR = LEFT;
            maxHomeX = MAX_DEFAULT_X;
            maxHomeY = MAX_DEFAULT_Y;
            maxHomeRoom = MAX_DEFAULT_ROOM;
            maxHomeDir = MAX_DEFAULT_DIR;
            maxX = maxHomeX;
            maxY = maxHomeY;
            maxRoom = maxHomeRoom;
            maxDir = maxHomeDir;
        }
    }
    
    if (global.mmStars >= (CHERRY_GOAL * (2/3)) && !eventTracker[EVENT_OPEN_WAR])
        eventTracker[EVENT_OPEN_WAR] = true;
    
    if (eventTracker[EVENT_GAVE_CATFOOD] && !eventTracker[EVENT_CATFOOD_AFTERMATH] && room != rm41_MicroMeowvania && room != rm41_MicroMeowvaniaInt)
        eventTracker[EVENT_CATFOOD_AFTERMATH] = true;
    
    if (room == rm41_RegularEnding)
    {
        with (o41_Max)
        {
            if (x >= 872)
                instance_destroy();
        }
        
        with (o41_Mini)
        {
            if (x >= 872 && visible)
            {
                with (o41_Game)
                    scrSfx(soundDoorClose, 50);
                
                disableMovement = true;
                visible = false;
            }
        }
        
        if (instance_number(o41_Max) == 0 && o41_Mini.disableMovement)
        {
            if (!timeReversed)
                scr41_LoadCutScene(CUT_ENDING);
            else
                scr41_LoadCutScene(CUT_CHERRY_ENDING);
            
            exit;
        }
    }
    
    if (room == rm41_SmallWirePath && !eventTracker[EVENT_VISITED_MOUSE] && intAtomX == 1 && intAtomY == 4)
        eventTracker[EVENT_VISITED_MOUSE] = true;
    
    if (room == rm41_SmallDrop && !eventTracker[EVENT_VISITED_INSIDE_WALL] && verify(o41_Mini))
    {
        if (o41_Mini.x < 300 && o41_Mini.y < 200)
            eventTracker[EVENT_VISITED_INSIDE_WALL] = true;
    }
    
    if (room == rm41_MicroHeistInt && !eventTracker[EVENT_DID_HEIST])
        eventTracker[EVENT_DID_HEIST] = true;
    
    if (room == rm41_Regular && eventTracker[EVENT_DID_HEIST] && !eventTracker[EVENT_LEFT_HEIST_AREA])
        eventTracker[EVENT_LEFT_HEIST_AREA] = true;
    
    if (room != rm41_SmallWirePath && eventTracker[EVENT_EGG_RETURN] && !eventTracker[EVENT_LEFT_EGG_RETURN])
        eventTracker[EVENT_LEFT_EGG_RETURN] = true;
    
    if (room == rm41_Micro && global.mmObjUnder.type == o41_Mouse2 && !eventTracker[EVENT_MET_MOUSE_MAGE])
    {
        if (verify(o41_Mini) && verify(o41_PlasmageRat))
        {
            if (abs(o41_Mini.x - o41_PlasmageRat.x) <= 120 && abs(o41_Mini.y - o41_PlasmageRat.y) <= 120)
            {
                scr41_LoadCutScene(CUT_PLASMAGE_MOUSE);
                exit;
            }
        }
    }
    
    if (room == rm41_Micro && global.mmObjUnder.type == o41_Mouse2 && !eventTracker[EVENT_SAVED_MOUSE] && eventTracker[EVENT_MET_MOUSE_MAGE])
    {
        var plasmoidThrown = false;
        
        with (o41__Thrown)
        {
            if (type == o41_PlasmageEnemy)
                plasmoidThrown = true;
        }
        
        if (instance_number(o41_PlasmageEnemy) == 0 && !plasmoidThrown && global.mmObj.type != o41_PlasmageEnemy && global.mmStoreObj[0].type != o41_PlasmageEnemy && global.mmStoreObj[1].type != o41_PlasmageEnemy)
            eventTracker[EVENT_SAVED_MOUSE] = true;
    }
    
    if (room == rm41_SmallDrop && !eventTracker[EVENT_SAVED_MOUSE] && eventTracker[EVENT_MET_MOUSE_MAGE])
    {
        if (instance_number(o41_PlasmageEnemy) > 0 || global.mmObj.type == o41_PlasmageEnemy || global.mmStoreObj[0].type == o41_PlasmageEnemy || global.mmStoreObj[1].type == o41_PlasmageEnemy)
        {
            eventTracker[EVENT_SAVED_MOUSE] = true;
            scr41_ReconcileEvents();
        }
    }
    
    if (timeInRoom == 3 && room == rm41_SmallWirePath && !global.mmUpgrades[UP_CHITIN] && instance_number(o41_Roach) == 0)
        instance_create(1440, 688, o41_UpgradeChitin);
    
    if (room == rm41_MicroLivingShiny && !eventTracker[EVENT_LIVING_SHINY] && global.mmObj.type == o41_RunningStar)
    {
        eventTracker[EVENT_LIVING_SHINY] = true;
        scr41_LoadCutScene(CUT_LIVING_SHINY);
    }
    
    if (room != rm41_MicroHexagonia && room != rm41_MicroHexagoniaInt && eventTracker[EVENT_HEXAN_GOT_BOOK] && !eventTracker[EVENT_HEXAN_CONVERSION])
        eventTracker[EVENT_HEXAN_CONVERSION] = true;
    
    if (room == rm41_MicroTardigradeLair && instance_number(o41_TardigradeDeathFX) > 0)
    {
        eventTracker[EVENT_KILLED_WATER_BEAR] = true;
        eventTracker[EVENT_KING_MISSION] = true;
        eventTracker[EVENT_TALKED_TO_GHOST] = true;
    }
    
    if (room == rm41_Micro && global.mmObjUnder.type == o41_DeadFly)
        eventTracker[EVENT_PILOT_DEAD] = true;
    
    if (room == rm41_MicroMoldovia && !eventTracker[EVENT_RETURN_BOOK])
    {
        var book = collision_rectangle(832, 240, 839, 247, o41_MoldokBook, 0, 1);
        
        if (verify(book))
        {
            eventTracker[EVENT_RETURN_BOOK] = true;
            
            with (book)
                canPickup = false;
            
            scr41_LoadCutScene(CUT_RETURN_BOOK);
        }
    }
    
    if (room == rm41_Micro && smallX == 424 && smallY == 387)
    {
        if (eventTracker[EVENT_RETURN_BOOK] && !eventTracker[EVENT_GREAT_ONE])
        {
            if (o41_Mini.x >= 496 && o41_Mini.x <= 640 && o41_Mini.y == 291)
                scr41_LoadCutScene(CUT_GREAT_ONE);
        }
    }
}
