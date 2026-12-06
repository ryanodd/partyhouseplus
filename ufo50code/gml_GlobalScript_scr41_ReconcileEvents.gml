function scr41_ReconcileEvents()
{
    if (eventTracker[EVENT_VISITED_MOUSE])
    {
        with (o41_WarrenDoor)
        {
            if (y > 2000)
            {
                repeat (4)
                {
                    var block = instance_place(x, y, o41__Pickup);
                    
                    with (block)
                        instance_destroy();
                }
                
                var creature = instance_place(x, y - 16, o41__PickupCreature);
                
                with (creature)
                    instance_destroy();
            }
        }
    }
    
    if (eventTracker[EVENT_VISITED_INSIDE_WALL])
    {
        with (o41_WarrenDoor)
        {
            if (y < 2000)
            {
                repeat (4)
                {
                    var block = instance_place(x, y, o41__Pickup);
                    
                    with (block)
                        instance_destroy();
                }
                
                var creature = instance_place(x, y - 16, o41__PickupCreature);
                
                with (creature)
                    instance_destroy();
            }
        }
    }
    
    if (room == rm41_SmallWirePath)
    {
        with (o41_Mouse)
        {
            var completed = false;
            
            if (is_array(o41_Game.npcMemory))
            {
                for (var i = 0; i < array_length(o41_Game.npcMemory); i++)
                {
                    if (o41_Game.npcMemory[i] == completedMemory)
                        completed = true;
                }
            }
            
            if (completed)
                instance_create(rewardObjX, rewardObjY, rewardObj);
        }
    }
    
    if (room == rm41_Small && eventTracker[EVENT_KNOB_OPEN])
    {
        instance_create(6048, 2848, o41_DoorknobOpen);
        instance_create(5952, 2928, o41_Platform128);
    }
    
    if (room == rm41_Regular && eventTracker[EVENT_KNOB_OPEN] && !timeReversed)
    {
        with (o41_Door)
            image_index = 3;
        
        instance_create(248, 140, o41_Platform8);
    }
    
    if (room == rm41_Small && eventTracker[EVENT_SOCKET_BLOWN])
    {
        instance_create(5808, 3600, o41_OpenSocket);
        instance_create(5808, 3696, o41_OpenSocket);
        instance_create(1200, 3600, o41_OpenSocket);
        instance_create(1200, 3696, o41_OpenSocket);
        instance_create(5824, 3624, o41_EntranceManual);
        instance_create(5824, 3720, o41_EntranceManual);
        instance_create(1216, 3624, o41_EntranceManual);
        instance_create(1216, 3720, o41_EntranceManual);
    }
    
    if (room == rm41_SmallDoorknob && eventTracker[EVENT_BEAT_GEARFACE])
    {
        with (o41_GearFace)
            instance_destroy();
        
        with (o41_KingMittens)
        {
            instance_create(x, y, o41_KingMittensB);
            instance_destroy();
        }
        
        if (!eventTracker[EVENT_DOOR_OPENED])
            instance_create(720, 48, o41_MaxTiedUp);
    }
    else if (room == rm41_SmallDoorknob && eventTracker[EVENT_FIGHT_GEARFACE])
    {
        with (o41_GearFace)
        {
            if (instance_number(o41_GearFaceBoss) == 0)
                instance_create(x, y, o41_GearFaceBoss);
            
            instance_destroy();
        }
        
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
        
        instance_create(720, 48, o41_MaxTiedUp);
        
        with (o41_KingMittens)
            canTalk = false;
        
        with (o41_Platform16)
            instance_destroy();
        
        with (o41_RoyalGuard)
            depth = 30;
    }
    
    if (room == rm41_MicroGearHead && eventTracker[EVENT_FIGHT_GEARFACE])
    {
        with (o41_GiantGearTooth)
            instance_destroy();
    }
    
    if (room == rm41_SmallPiggyBank)
    {
        if (o41_Game.eventTracker[EVENT_PIG_OPEN])
        {
            with (o41_PigDoor)
                image_index = 1;
            
            instance_create(144, 232, o41_ExitManual);
            instance_create(160, 232, o41_ExitManual);
        }
        else
        {
            with (o41_PigDoor)
                image_index = 0;
        }
    }
    else if (room == rm41_Small)
    {
        if (o41_Game.eventTracker[EVENT_PIG_OPEN])
        {
            with (o41_PigDoor)
                image_index = 2;
            
            instance_create(3456, 3064, o41_ExitManual);
            instance_create(3472, 3064, o41_ExitManual);
        }
        else
        {
            with (o41_PigDoor)
                instance_destroy();
        }
    }
    
    if (room == rm41_Small && o41_Game.eventTracker[EVENT_SNOW_GLOBE])
    {
        instance_create(3408, 3408, o41_SnowFX);
        instance_create(3576, 3456, o41_AngelAwake);
        instance_create(3440, 3552, o41_Cloud);
        instance_create(3456, 3616, o41_Cloud);
        instance_create(3472, 3680, o41_Cloud);
        instance_create(3648, 3680, o41_Cloud);
        instance_create(3664, 3616, o41_Cloud);
        instance_create(3680, 3552, o41_Cloud);
        
        if (eventTracker[EVENT_GOT_WINGS] && !global.mmUpgrades[UP_WINGS] && !instance_exists(o41_UpgradeWings))
            instance_create(3568, 3536, o41_UpgradeWings);
    }
    
    if (room == rm41_RegularEnding)
    {
        var newObj = instance_create(56, 148, o41_Max);
        
        with (newObj)
        {
            mode = PATROL;
            faceDirection = RIGHT;
        }
    }
    
    if (room == rm41_Micro && smallX == 5832 && smallY == 3683)
    {
        if (eventTracker[EVENT_SOCKET_BLOWN])
        {
            with (o41_MachineFrame)
            {
                image_index = 1;
                
                if (instance_number(o41_Gear) == 0 && global.mmObj.type != o41_Gear && global.mmStoreObj[0].type != o41_Gear && global.mmStoreObj[1].type != o41_Gear && !o41_Game.eventTracker[o41_Game.EVENT_DELIVERED_GEAR])
                    instance_create(x + 64, y + 80, o41_Gear);
            }
            
            with (o41_MachinePart)
            {
                if (scrIRandomRange(1, 4) == 1)
                    instance_destroy();
            }
            
            with (o41_HexanInventor)
                sprite_index = s41_HexanInventorUpset;
        }
    }
    
    if (room == rm41_Micro && global.mmObjUnder.type == o41_Max)
    {
        if (eventTracker[EVENT_FLEAS_DEFEATED])
        {
            with (o41_Flea)
                instance_destroy();
        }
    }
    
    if (room == rm41_SmallDustVillage && eventTracker[EVENT_REMOVED_MITES])
    {
        with (o41_DustBunny3a)
        {
            instance_create(x, y, o41_DustBunny3b);
            instance_destroy();
        }
        
        with (o41_DustBunny4a)
        {
            instance_create(x, y, o41_DustBunny4b);
            instance_destroy();
        }
        
        with (o41_DustBunny5a)
        {
            instance_create(x, y, o41_DustBunny5b);
            instance_destroy();
        }
        
        scr41_ObjectReconcile();
    }
    
    if (room == rm41_SmallDustVillage && eventTracker[EVENT_CREATED_NEW_DUST_BUNNY])
        instance_create(256, 128, o41_DustBunny6);
    
    if (room == rm41_SmallWirePath && eventTracker[EVENT_EGG_RETURN])
    {
        with (o41_Termite2a)
        {
            instance_create(x, y, o41_Termite2b);
            instance_destroy();
        }
        
        with (o41_Termite3)
        {
            hasRequestReward = false;
            merchant = true;
        }
        
        scr41_ObjectReconcile();
        
        if (eventTracker[EVENT_LEFT_EGG_RETURN])
        {
            with (o41_Termite4a)
            {
                instance_create(x, y, o41_Termite4b);
                instance_destroy();
            }
            
            tile_add(bg41_Paul, 432, 128, 80, 80, 1136, 232, 1000000);
        }
    }
    
    if (room == rm41_Small && eventTracker[EVENT_OPENED_POT_DOOR])
    {
        with (o41_PotDoorClosed)
        {
            instance_create(x, y, o41_PotDoor);
            instance_create(x + 16, y + 16, o41_EntranceManual);
            instance_destroy();
        }
    }
    
    if (room == rm41_Small && eventTracker[EVENT_OPENED_COCKROACH_DOOR])
    {
        with (o41_WarrenDoorClosed)
        {
            instance_create(x, y, o41_WarrenDoor);
            instance_create(x + 16, y + 16, o41_EntranceManual);
            instance_destroy();
        }
    }
    
    if (room == rm41_BookInterior && eventTracker[EVENT_CLEAR_SILVERFISH])
    {
        with (o41_SilverEgg)
            instance_destroy();
        
        with (o41_SilverFish)
            instance_destroy();
    }
    
    if (room == rm41_Small && eventTracker[EVENT_BOOKWORM_REWARD])
    {
        with (o41_Bookworm)
            instance_destroy();
        
        with (o41_BookDoorClosed)
        {
            doorSprite = instance_create(x, y, o41_WarrenDoor);
            
            with (doorSprite)
                sprite_index = s41_BookDoor;
            
            instance_create(x + 16, y + 16, o41_EntranceManual);
            instance_destroy();
        }
    }
    
    if (room == rm41_Regular && !lampOn)
    {
        var lampTile = tile_layer_find(1000000, 152, 104);
        tile_delete(lampTile);
        tile_add(bg41_Infinitesimal, 112, 64, 16, 16, 144, 96, 1000000);
    }
    
    if (room == rm41_Small)
    {
        if (lampOn)
        {
            with (o41_Din)
                instance_destroy();
            
            instance_create(864, 976, o41_LampOn);
        }
        else if (!lampOn)
        {
            with (o41_LampOn)
                instance_destroy();
            
            instance_create(864, 976, o41_LampOff);
            
            with (o41_LampPlatform)
                image_index = 1;
        }
    }
    
    if (room == rm41_Small)
    {
        if (eventTracker[EVENT_OPEN_WAR])
        {
            with (o41_PlasKnightDoor)
                instance_destroy();
            
            with (o41_PlasKnightOutlet)
                instance_destroy();
            
            with (o41_PlasKnightBook)
                instance_destroy();
            
            with (o41_PlasKnightBook2)
                instance_destroy();
        }
        else if (eventTracker[EVENT_KING_EXPAND])
        {
            if (!eventTracker[EVENT_PAID_KING])
                instance_create(5088, 3832, o41_PlasKnightRoof);
            
            with (o41_PlasmoidFighter)
                instance_destroy();
            
            with (o41_PlasmageEnemy)
                instance_destroy();
        }
        else
        {
            for (var i = 0; i < 6; i++)
            {
                for (var j = 0; j < 5; j++)
                    tile_layer_delete_at(1000000, 4256 + (16 * i), 2512 + (16 * j));
            }
            
            var entrance = collision_rectangle(4256, 2512, 4336, 2576, o41_EntranceManual, false, true);
            
            with (entrance)
                instance_destroy();
            
            with (o41_PlasKnightBook2)
                instance_destroy();
            
            with (o41_PlasmoidFighter)
                instance_destroy();
            
            with (o41_PlasmageEnemy)
                instance_destroy();
        }
    }
    
    if (room == rm41_SmallBase)
    {
        if (eventTracker[EVENT_OPEN_WAR])
        {
            with (o41_PlasKnightBook3)
                instance_destroy();
            
            with (o41_PlasknightBook4)
                instance_destroy();
        }
        else
        {
            with (o41_PlasmoidFighter)
                instance_destroy();
        }
    }
    
    if (room == rm41_SmallDustVillage)
    {
        if (eventTracker[EVENT_KING_EXPAND])
        {
            with (o41_PlasKnightDust)
                instance_destroy();
            
            instance_create(32, 176, o41_AntDust);
            
            with (o41_DustBunny7)
            {
                passiveText = false;
                passiveText[0] = scrStringExt("cut_dust_bunny_7_ant1", 0, DIALOGUE_LENGTH, 0);
            }
        }
    }
    
    if (room == rm41_Small)
    {
        if (eventTracker[EVENT_OPEN_WAR])
        {
            with (o41_Cricket)
            {
                if (x < 2400)
                    instance_destroy();
            }
            
            if (eventTracker[EVENT_EGG_RETURN])
            {
                with (o41_Digger1)
                {
                    var ant = instance_create(x - 160, y, o41_ArmyAnt);
                    
                    with (ant)
                    {
                        faceDirection = LEFT;
                        timer = 0;
                    }
                    
                    instance_destroy();
                }
            }
        }
        else if (eventTracker[EVENT_KING_EXPAND])
        {
            with (o41_Cricket)
            {
                if (x < 2400)
                    instance_destroy();
            }
            
            if (eventTracker[EVENT_EGG_RETURN])
            {
                with (o41_Digger1)
                {
                    var ant = instance_create(x - 160, y, o41_ArmyAnt);
                    
                    with (ant)
                    {
                        faceDirection = LEFT;
                        timer = 0;
                    }
                    
                    instance_destroy();
                }
            }
            
            with (o41_ArmyAntAtWar)
                instance_destroy();
        }
        else
        {
            with (o41_ArmyAnt)
                instance_destroy();
        }
    }
    
    if (room == rm41_MicroHexagonia)
    {
        if (eventTracker[EVENT_ARTIFACT_RETURN])
        {
            with (o41_HexanDoorClosed)
                instance_destroy();
            
            if (instance_number(o41_DoorMicroRoomE) == 0)
                instance_create(880, 336, o41_DoorMicroRoomE);
        }
        else
        {
            with (o41_DoorMicroRoomE)
                instance_destroy();
        }
    }
    
    if (room == rm41_MicroHexagoniaInt)
    {
        if (babiesReturned >= 1)
            instance_create(928, 472, o41_HexanBabySafe);
        
        if (babiesReturned >= 2)
            instance_create(944, 472, o41_HexanBabySafe);
        
        if (babiesReturned >= 3)
            instance_create(1056, 472, o41_HexanBabySafe);
        
        if (babiesReturned >= 4)
            instance_create(896, 456, o41_HexanBabySafe);
        
        if (babiesReturned >= 5)
            instance_create(912, 456, o41_HexanBabySafe);
        
        if (babiesReturned >= 6)
            instance_create(928, 456, o41_HexanBabySafe);
        
        if (babiesReturned >= 7)
            instance_create(944, 456, o41_HexanBabySafe);
        
        if (babiesReturned >= 8)
            instance_create(1056, 456, o41_HexanBabySafe);
        
        if (babiesReturned >= 9)
            instance_create(896, 440, o41_HexanBabySafe);
        
        if (babiesReturned >= 10)
            instance_create(912, 440, o41_HexanBabySafe);
        
        if (babiesReturned >= 11)
            instance_create(928, 440, o41_HexanBabySafe);
        
        if (babiesReturned >= 12)
            instance_create(944, 440, o41_HexanBabySafe);
        
        if (babiesReturned >= 13)
            instance_create(1056, 440, o41_HexanBabySafe);
        
        if (babiesReturned >= 14)
            instance_create(896, 424, o41_HexanBabySafe);
        
        if (babiesReturned >= 15)
            instance_create(912, 424, o41_HexanBabySafe);
        
        if (babiesReturned >= 16)
            instance_create(928, 424, o41_HexanBabySafe);
        
        if (babiesReturned >= 17)
            instance_create(944, 424, o41_HexanBabySafe);
        
        if (babiesReturned >= 18)
            instance_create(1056, 424, o41_HexanBabySafe);
    }
    
    if (room == rm41_MicroHexagoniaInt)
    {
        if (eventTracker[EVENT_VIRUS_COLLECTED] && verify(o41_Hexan12))
        {
            if (o41_Hexan12.objGiven != -4)
                virusCollected = o41_Hexan12.objGiven;
        }
        
        if (virusCollected != -4)
            instance_create(1344, 456, virusCollected);
    }
    
    if (room == rm41_Small)
    {
        if (scr41_HasVisited(5384, 3923))
        {
            var marker = instance_create(5376, 3920, o41_ShrinkMarker);
            
            with (marker)
                image_index = 0;
        }
        
        if (scr41_HasVisited(5464, 3923))
        {
            var marker = instance_create(5456, 3920, o41_ShrinkMarker);
            
            with (marker)
                image_index = 1;
        }
        
        if (scr41_HasVisited(6200, 2835))
        {
            var marker = instance_create(6192, 2832, o41_ShrinkMarker);
            
            with (marker)
                image_index = 1;
        }
        
        if (scr41_HasVisited(3480, 1507))
        {
            var marker = instance_create(3472, 1504, o41_ShrinkMarker);
            
            with (marker)
                image_index = 6;
        }
        
        if (scr41_HasVisited(1144, 1331))
        {
            var marker = instance_create(1136, 1328, o41_ShrinkMarker);
            
            with (marker)
                image_index = 7;
        }
        
        if (scr41_HasVisited(584, 3155))
        {
            var marker = instance_create(576, 3152, o41_ShrinkMarker);
            
            with (marker)
                image_index = 8;
        }
        
        if (scr41_HasVisited(1880, 3155))
        {
            var marker = instance_create(1872, 3152, o41_ShrinkMarker);
            
            with (marker)
                image_index = 8;
        }
        
        if (scr41_HasVisited(4088, 1619))
        {
            var marker = instance_create(4080, 1616, o41_ShrinkMarker);
            
            with (marker)
                image_index = 10;
        }
    }
    
    if (!eventTracker[EVENT_HEXAN_FIRST_MEET] && scr41_GetLevel() == LEVEL_MICRO)
    {
        with (o41_HexanWild1)
            rewardEvent = EVENT_HEXAN_FIRST_MEET;
    }
    
    if (!eventTracker[EVENT_ALGEAN_FIRST_MEET] && scr41_GetLevel() == LEVEL_MICRO)
    {
        with (o41_AlgeanHermit)
        {
            completedText = false;
            completedScene = CUT_ALGEAN_FIRST_MEET;
            passiveText = false;
            passiveText = scrStringExt("algean_random_1", 0, DIALOGUE_LENGTH, 0);
            rewardEvent = EVENT_ALGEAN_FIRST_MEET;
        }
    }
    
    if (room == rm41_MicroMeowvaniaInt && eventTracker[EVENT_CATFOOD_AFTERMATH])
    {
        with (o41_Plasmoid5)
        {
            instance_create(x, y + 8, o41_Plasmoid5Shrunk);
            instance_destroy();
        }
    }
    
    if (room == rm41_MicroMeowvania && eventTracker[EVENT_LOCKUP_PRISONER])
    {
        with (o41_HexanPrisoner)
            instance_destroy();
    }
    
    if (room == rm41_MicroMeowvaniaInt && eventTracker[EVENT_LOCKUP_PRISONER])
        instance_create(880, 560, o41_HexanPrisoner);
    
    if (eventTracker[EVENT_PRISONER_GETS_KEY] && !eventTracker[EVENT_PRISONER_ESCAPES] && room != rm41_MicroMeowvania && room != rm41_MicroMeowvaniaInt)
        eventTracker[EVENT_PRISONER_ESCAPES] = true;
    
    if (room == rm41_MicroMeowvania && eventTracker[EVENT_PRISONER_ESCAPES])
    {
        with (o41_HexanPrisoner)
            instance_destroy();
        
        with (o41_PlasKnightJailer)
        {
            instance_create(x, y, o41_PlasKnightJailerB);
            instance_destroy();
        }
    }
    
    if (room == rm41_MicroHexagonia && eventTracker[EVENT_PRISONER_ESCAPES])
        instance_create(640, 384, o41_HexanPrisonerFreed);
    
    if (room == rm41_Small && !eventTracker[EVENT_LEFT_HEIST_AREA])
    {
        with (o41_PlasKnightGame)
            instance_destroy();
    }
    
    if (room == rm41_SmallDrop && eventTracker[EVENT_SAVED_MOUSE])
    {
        with (o41_Mouse2)
        {
            sprite_index = s41_Mouse;
            ADDITIONAL_HEIGHT = 43;
        }
        
        var wall = instance_position(56, 1320, o41__Wall);
        
        with (wall)
            instance_destroy();
    }
    
    if (room == rm41_Micro && global.mmObjUnder.type == o41_Mouse2)
    {
        if (eventTracker[EVENT_MET_MOUSE_MAGE])
        {
            with (o41_PlasmageRat)
            {
                var enemy = instance_create(x, y - 16, o41_PlasmageEnemy);
                
                with (enemy)
                    faceDirection = other.faceDirection;
                
                instance_destroy();
            }
        }
        
        if (eventTracker[EVENT_SAVED_MOUSE])
        {
            with (o41_PlasmageEnemy)
                instance_destroy();
        }
    }
    
    if (room == rm41_SmallPiggyBank && eventTracker[EVENT_DELIVERED_GEAR] && eventTracker[EVENT_MET_KING])
    {
        with (o41_Engineer)
        {
            instance_create(x, y, o41_EngineerB);
            instance_destroy();
        }
    }
    
    if (room == rm41_SmallClock && eventTracker[EVENT_CHERRY_QUEST] && eventTracker[EVENT_TALK_TO_PONGO])
    {
        with (o41_ClockKeeper)
        {
            instance_create(x, y, o41_ClockKeeperB);
            instance_destroy();
        }
    }
    
    if (timeReversed)
    {
        with (o41__PartyGoer)
            instance_destroy();
        
        tile_layer_delete(900000);
        tile_layer_delete(800000);
        instance_create(0, 0, o41_FinalDialogue);
        
        with (o41_DoorReversed)
            image_index = 4;
    }
    
    if (room == rm41_MicroFaceHalf || room == rm41_MicroFaceHalf3)
    {
        if (eventTracker[EVENT_FACE_HALF])
        {
            with (o41_WorseHalf)
                instance_destroy();
            
            with (o41_BetterHalf)
                instance_destroy();
        }
    }
    
    if (room == rm41_SmallDrop && !eventTracker[EVENT_SAD_SPIDER])
        tile_layer_delete(900000);
    
    if (room == rm41_SmallDrop && eventTracker[EVENT_SAD_SPIDER])
    {
        with (o41_SadSpider)
        {
            instance_create(x, y, o41_SadSpiderB);
            instance_destroy();
        }
    }
    
    if (room == rm41_MicroHexagonia && eventTracker[EVENT_HEXAN_CONVERSION])
    {
        with (o41_Hexan2)
        {
            instance_create(x, y, o41_Hexan2b);
            instance_destroy();
        }
    }
    
    if (room == rm41_MicroLamp2int && eventTracker[EVENT_LAMPIAN_CITIZEN])
    {
        with (o41_LampianSwitchKeeper)
        {
            requestObj = o41_LampianBook;
            requestObjDisappear = false;
            requestText = false;
            requestText[0] = scrStringExt("switch_keeper2_q1", 0, 72, 0);
            
            if (other.lampOn)
            {
                mustRequest = true;
                requestText[1] = scrStringExt("switch_keeper2_q2", 0, 72, 0);
                requestText[2] = scrStringExt("switch_keeper2_q3", 0, 72, 0);
                requestText[3] = scrStringExt("switch_keeper2_q4", 0, 72, 0);
            }
            else
            {
                mustRequest = false;
                requestText[1] = scrStringExt("switch_keeper2_q2alt", 0, 72, 0);
                requestText[2] = scrStringExt("switch_keeper2_q3alt", 0, 72, 0);
            }
            
            requestShortText = requestText;
        }
    }
    
    if (timeInRoom < 3 && (prevRoom == rm41_MicroLamp3 || prevRoom == rm41_MicroLamp3int))
    {
        var fly = instance_create(1472, 976, o41_FlyLampian);
        
        with (fly)
            faceDirection = LEFT;
    }
    
    if (room == rm41_MicroLamptopia && eventTracker[EVENT_MADE_PILGRIMAGE] && !eventTracker[EVENT_LAMPIAN_CITIZEN])
    {
        with (o41__NPC)
            instance_destroy();
        
        var char = instance_create(666, 456, o41__NPC);
        
        with (char)
        {
            species = SPECIES_LAMPIAN;
            faceDirection = LEFT;
            ADDITIONAL_HEIGHT = 31;
            dialogueColor = global.palette[3];
            sprite_index = s41_Lampian;
            autoTalk = true;
            hasRequestReward = true;
            requestEvent = EVENT_MADE_PILGRIMAGE;
            
            if (o41_Game.eventTracker[o41_Game.EVENT_VISITED_LAMPTOPIA])
            {
                completedText[0] = scrStringExt("lampian_welcome_c1", "*", DIALOGUE_LENGTH, 0);
                completedText[1] = scrStringExt("lampian_welcome_c2", "*", DIALOGUE_LENGTH, 0);
                completedText[2] = scrStringExt("lampian_welcome_c3", "*", DIALOGUE_LENGTH, 0);
                completedText[3] = scrStringExt("lampian_welcome_c4", "*", DIALOGUE_LENGTH, 0);
            }
            else
            {
                completedText[0] = scrStringExt("lampian_welcome_c1alt", "*", DIALOGUE_LENGTH, 0);
                completedText[1] = scrStringExt("lampian_welcome_c2alt", "*", DIALOGUE_LENGTH, 0);
                completedText[2] = scrStringExt("lampian_welcome_c3alt", "*", DIALOGUE_LENGTH, 0);
                completedText[3] = scrStringExt("lampian_welcome_c4alt", "*", DIALOGUE_LENGTH, 0);
            }
            
            passiveText = scrStringExt("lampian_welcome_p1", "*", DIALOGUE_LENGTH, 0);
            rewardEvent = EVENT_LAMPIAN_CITIZEN;
            depth = 26;
        }
        
        char = instance_create(712, 408, o41_LampianWelcomer);
        
        with (char)
        {
            faceDirection = LEFT;
            sprite_index = s41_Lampian2;
            dialogueColor = global.palette[13];
        }
        
        char = instance_create(568, 424, o41_LampianWelcomer);
        
        with (char)
            sprite_index = s41_LampianShade;
        
        char = instance_create(568, 376, o41_LampianWelcomer);
        
        with (char)
        {
            sprite_index = s41_LampianShade2;
            dialogueColor = global.palette[13];
        }
        
        char = instance_create(544, 456, o41_LampianWelcomer);
        
        with (char)
        {
        }
        
        char = instance_create(600, 456, o41_LampianWelcomer);
        
        with (char)
        {
            sprite_index = s41_Lampian2;
            dialogueColor = global.palette[13];
        }
        
        char = instance_create(720, 456, o41_LampianWelcomer);
        
        with (char)
        {
            faceDirection = LEFT;
            sprite_index = s41_LampianShade;
        }
        
        char = instance_create(760, 360, o41_LampianWelcomer);
        
        with (char)
        {
            faceDirection = LEFT;
            sprite_index = s41_LampianShade2;
            dialogueColor = global.palette[13];
        }
        
        char = instance_create(488, 456, o41_LampianWelcomer);
        
        with (char)
        {
        }
    }
    
    if (room == rm41_MicroLamptopia && !eventTracker[EVENT_VISITED_LAMPTOPIA])
        eventTracker[EVENT_VISITED_LAMPTOPIA] = true;
    
    if (room == rm41_MicroAlgaeaInt && eventTracker[EVENT_KING_MISSION])
    {
        with (o41_AlgeanKing)
        {
            instance_create(x, y, o41_AlgeanKingB);
            instance_destroy();
        }
    }
    
    if (room == rm41_MicroAlgaea && eventTracker[EVENT_ALGEAN_HOUSE_BUILT] > 0 && eventTracker[EVENT_ALGEAN_HOUSE_BUILT] < 3 && instance_number(o41_QuickAlgeanHouseOpen) == 0)
    {
        instance_create(1712, 432, o41_StickyBlockCollected);
        
        if (eventTracker[EVENT_ALGEAN_HOUSE_BUILT] > 1)
            instance_create(1728, 432, o41_StickyBlockCollected);
    }
    
    if (room == rm41_MicroAlgaea && eventTracker[EVENT_ALGEAN_HOUSE_BUILT] >= 3 && instance_number(o41_QuickAlgeanHouseOpen) == 0)
    {
        instance_create(1600, 384, o41_QuickAlgeanHouseOpen);
        
        with (o41_AlgeanArchitect)
            instance_destroy();
        
        with (o41_StickyBlockCollected)
            instance_destroy();
    }
    
    if (room == rm41_Micro && global.mmObjUnder.type == o41_FlyLampian)
    {
        instance_create(1032, 464, o41_LampianFly3);
        instance_create(1064, 464, o41_FlyController);
    }
    
    if (room == rm41_Micro && global.mmObjUnder.type == o41_FlyAlgean)
    {
        with (o41_BlockMicro)
        {
            instance_create(x, y, o41_CrateMicro);
            instance_destroy();
        }
        
        if (global.mmObjUnder.faceDirection == LEFT)
        {
            with (o41_AlgeanPilot)
                faceDirection = LEFT;
            
            with (o41_AlgeanHorn)
                image_xscale = -1;
        }
    }
    
    if (room == rm41_Micro && global.mmObjUnder.type == o41_DeadFly)
    {
        with (o41_BlockMicro)
        {
            instance_create(x, y, o41_CrateMicro);
            instance_destroy();
        }
        
        with (o41_CrateMicro)
        {
            if (x > 650 && x < 670)
            {
                instance_create(x, y, o41_QueensCrate);
                instance_destroy();
            }
        }
    }
    
    if (room == rm41_MicroEastAlgeaInt && eventTracker[EVENT_DELIVERED_LETTER])
    {
        with (o41_LoveLetter)
            instance_destroy();
        
        with (o41_BeldorLover)
        {
            requestShortText = false;
            requestShortText[0] = scrStringExt("beldor_lover_qs1_alt", "*", DIALOGUE_LENGTH, 0);
        }
    }
    
    if (room == rm41_MicroEastAlgeaInt && eventTracker[EVENT_LOVERS_TOGETHER])
    {
        with (o41_BeldorLover)
            instance_destroy();
    }
    
    if (room == rm41_MicroAlgaea && eventTracker[EVENT_LOVERS_TOGETHER])
    {
        with (o41_Algean12)
            instance_destroy();
        
        instance_create(1272, 352, o41_AlgeanCouple1);
        instance_create(1288, 368, o41_AlgeanCouple2);
    }
    
    if (room == rm41_MicroAlgShipCenter2 && eventTracker[EVENT_STOPPED_WAR])
    {
        with (o41_AlgeanShipper4)
            instance_destroy();
        
        with (o41_AlgeanShipper5)
            instance_destroy();
    }
    
    if (room == rm41_Micro && smallX == 2072 && smallY == 3219 && eventTracker[EVENT_SAVED_KNIGHT])
    {
        with (o41_BeldorDying)
            instance_destroy();
    }
    
    if (room == rm41_MicroEastAlgea && !eventTracker[EVENT_SAVED_KNIGHT])
    {
        with (o41_BeldorSaved)
            instance_destroy();
    }
    
    if (room == rm41_Small && eventTracker[EVENT_SAVED_KNIGHT])
    {
        with (o41_ShrinkMarker8)
        {
            if (x == 2064 && y == 3216)
                instance_destroy();
        }
    }
    
    if (room == rm41_MicroMoldovia && eventTracker[EVENT_RETURN_BOOK])
    {
        var book = instance_create(832, 240, o41_MoldokBook);
        
        with (book)
            canPickup = false;
    }
    
    if (room == rm41_MicroMoldoviaInt && eventTracker[EVENT_RETURN_EYE])
        var eye = instance_create(288, 472, o41_MoldokEyeRare);
    
    if (room == rm41_MicroMoldovia && eventTracker[EVENT_PLANT_TREE])
    {
        var tree = instance_create(1528, 448, o41_MoldWeedTree);
        
        with (tree)
        {
            var fruit = instance_create(x, y - 8, o41_MoldFruit);
            
            with (fruit)
            {
                rot = 270;
                gravityOn = false;
            }
            
            fruit = instance_create(x - 8, y + 8, o41_MoldFruit);
            
            with (fruit)
                gravityOn = false;
            
            fruit = instance_create(x + 24, y + 8, o41_MoldFruit);
            
            with (fruit)
            {
                gravityOn = false;
                flip = true;
            }
        }
    }
    
    if (room == rm41_Micro && smallX == 424 && smallY == 387)
    {
        if (eventTracker[EVENT_RETURN_BOOK])
        {
            with (o41_MoldokThrone)
                image_index = 1;
        }
    }
    
    if (room == rm41_SmallHoneycomb && eventTracker[EVENT_SAVED_BEE])
    {
        with (o41_Bee)
            sprite_index = s41_Bee;
    }
    
    if (room == rm41_SmallMeta && !eventTracker[EVENT_GRASSHOPPER])
    {
        with (o41_Grasshopper)
            instance_destroy();
    }
}
