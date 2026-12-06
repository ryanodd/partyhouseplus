function scr39_CursorLook()
{
    if (!instance_exists(o39__Game))
        exit;
    
    obj = instance_position(x, y, o39__ActiveObject);
    o39__Game.state = STATE_TEXT;
    var _currRoom = o39__Game.currRoom;
    scrSfx(o39__Game.soundActionDefault, 5);
    
    if (instance_exists(obj))
    {
        var _journal7 = instance_position(x, y, o39_aJournal07);
        
        if (instance_exists(_journal7))
        {
            scr39_SplitString(scr39_ItemGetDesc(_journal7.name));
            exit;
        }
        
        if (obj.name == "THE OPEN VENT")
        {
            if (obj.state == 0)
                scr39_SplitString(scrStringExt("look_paper_1", 0, 0, 0));
            else
                scr39_SplitString(scrStringExt("look_paper_2", 0, 0, 0));
            
            exit;
        }
        
        if (obj.name == "THE SHOWER")
        {
            if (o39_aShower.open == ITEM_CLOSED)
            {
                scr39_SplitString(scrString("look_shower"));
            }
            else if (instance_exists(o39_aKiller))
            {
                scr39_SplitString(scrString("default_killer"));
            }
            else
            {
                muteBGM();
                o39__Game.lastRoom = _currRoom;
                scr39_GotoRoom(ROOM_BATHROOM_TUB, GOTO_ROOM_STYLE_ZOOM);
            }
            
            exit;
        }
        
        if (obj.name == "THE MIRROR")
        {
            if (obj.activated == 0)
            {
                scr39_SplitString(scrString("look_mirror"));
            }
            else if (obj.activated == 1)
            {
                scr39_SplitString(scrString("look_mirror_broken"));
                scr39_TakeObject("THE NUMERICAL CODE");
                o39_aMirror.activated = 2;
            }
            else
            {
                scr39_SplitString(scrString("look_mirror_broken"));
            }
            
            exit;
        }
        
        if (obj.name == "THE RECIPE")
        {
            if (!o39__Game.hasRecipe)
            {
                scrSfx(o39__Game.soundComputerInteract, 10);
                scr39_SplitString(scrString("look_recipe"));
                o39__Game.hasRecipe = true;
                
                with (obj)
                    open = ITEM_OPEN;
                
                scrSaveGame(0);
            }
            else
            {
                scr39_SplitString(scrString("look_recipe_known"));
            }
            
            exit;
        }
        
        if (obj.name == "THE BULKHEAD DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_bulkhead_door"));
            else
                scr39_SplitString(scrString("look_bulkhead_door_open"));
            
            exit;
        }
        
        if (obj.name == "THE BOOKCASE")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_bookcase"));
            else
                scr39_SplitString(scrString("look_bookcase_open"));
            
            exit;
        }
        
        if (obj.name == "THE CAR DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_car_door"));
            else
                scr39_SplitString(scrString("look_car_door_open"));
            
            exit;
        }
        
        if (obj.name == "THE MEDICINE CABINET")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_medicine_cabinet"));
            else
                scr39_SplitString(scrString("look_medicine_cabinet_open"));
            
            exit;
        }
        
        if (obj.name == "THE DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_door"));
            else
                scr39_SplitString(scrString("look_door_open"));
            
            exit;
        }
        
        if (obj.name == "THE WOODEN DOOR")
        {
            if (scr39_RoomHasVisited(ROOM_BASEMENT))
                scr39_SplitString(scrString("look_hallway_to_basement"));
            else
                scr39_SplitString(scrString("look_hallway_door"));
            
            exit;
        }
        
        if (obj.name == "THE HALLWAY DOOR")
        {
            if (scr39_RoomHasVisited(ROOM_BATHROOM_UPPER))
                scr39_SplitString(scrString("look_upper_hall_to_bathroom"));
            else
                scr39_SplitString(scrString("look_wooden_door"));
            
            exit;
        }
        
        if (obj.name == "THE BASEMENT DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_basement_to_hallway"));
            else
                scr39_SplitString(scrString("look_basement_hallway_open"));
            
            exit;
        }
        
        if (obj.name == "THE FRONT DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_front_door"));
            else
                scr39_SplitString(scrString("look_front_door_open"));
            
            exit;
        }
        
        if (obj.name == "THE GARAGE DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_garage_door"));
            else
                scr39_SplitString(scrString("look_garage_door_open"));
            
            exit;
        }
        
        if (obj.name == "THE LOUNGE DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_lounge_door"));
            else
                scr39_SplitString(scrString("look_lounge_door_open"));
            
            exit;
        }
        
        if (obj.name == "THE SHED DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_shed_door"));
            else
                scr39_SplitString(scrString("look_shed_door_open"));
            
            exit;
        }
        
        if (obj.name == "THE SUNROOM DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_sunroom_door"));
            else
                scr39_SplitString(scrString("look_sunroom_door_open"));
            
            exit;
        }
        
        if (obj.name == "THE METAL DOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_metal_door"));
            else
                scr39_SplitString(scrString("look_metal_door_open"));
            
            exit;
        }
        
        if (obj.name == "THE LEVER")
        {
            if (obj.oiled == 0)
                scr39_SplitString(scrString("look_lever"));
            else
                scr39_SplitString(scrString("look_lever_oiled"));
            
            exit;
        }
        
        if (obj.name == "THE WIRES")
        {
            if (obj.activated == ITEM_OFF)
                scr39_SplitString(scrString("look_wires"));
            else
                scr39_SplitString(scrString("look_wires_fixed"));
            
            exit;
        }
        
        if (obj.name == "THE GARAGE")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_garage"));
            else
                scr39_SplitString(scrString("look_garage_open"));
            
            exit;
        }
        
        if (obj.name == "THE GARAGE DOOR MECHANISM")
        {
            if (obj.state == 0)
                scr39_SplitString(scrString("look_garage_door_mech"));
            else
                scr39_SplitString(scrString("look_garage_door_mech_fixed"));
            
            exit;
        }
        
        if (obj.name == "THE METAL GATE")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_metal_gate"));
            else
                scr39_SplitString(scrString("look_metal_gate_open"));
            
            exit;
        }
        
        if (obj.name == "THE FAMILY PORTRAIT")
        {
            if (o39__Game.insanity > 6)
                scr39_SplitString(scrString("look_family_portrait_torn"));
            else
                scr39_SplitString(scrString("look_family_portrait"));
            
            exit;
        }
        
        if (obj.name == "THE HAND")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_hand"));
            else
                scr39_SplitString(scrString("look_hand_cut"));
            
            exit;
        }
        
        if (obj.name == "THE BEDROOM DRAWERS")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_bedroom_drawers"));
            else
                scr39_SplitString(scrString("look_bedroom_drawers_empty"));
            
            exit;
        }
        
        if (obj.name == "THE FIRST LION")
        {
            if (obj.activated == ITEM_OFF)
                scr39_SplitString(scrString("look_first_lion"));
            else
                scr39_SplitString(scrString("look_first_lion_gem"));
            
            exit;
        }
        
        if (obj.name == "THE SECOND LION")
        {
            if (obj.activated == ITEM_OFF)
                scr39_SplitString(scrString("look_second_lion"));
            else
                scr39_SplitString(scrString("look_second_lion_gem"));
            
            exit;
        }
        
        if (obj.name == "THE THIRD LION")
        {
            if (obj.activated == ITEM_OFF)
                scr39_SplitString(scrString("look_third_lion"));
            else
                scr39_SplitString(scrString("look_third_lion_gem"));
            
            exit;
        }
        
        if (obj.name == "THE FOURTH LION")
        {
            if (obj.activated == ITEM_OFF)
                scr39_SplitString(scrString("look_fourth_lion"));
            else
                scr39_SplitString(scrString("look_fourth_lion_gem"));
            
            exit;
        }
        
        if (obj.name == "THE VANITY MIRROR")
        {
            if (obj.activated == ITEM_OFF)
                scr39_SplitString(scrString("look_vanity_mirror"));
            else
                scr39_SplitString(scrString("look_vanity_mirror_broken"));
            
            exit;
        }
        
        if (obj.name == "THE FANCY MIRROR")
        {
            if (obj.activated == ITEM_OFF)
                scr39_SplitString(scrString("look_fancy_mirror"));
            else
                scr39_SplitString(scrString("look_fancy_mirror_broken"));
            
            exit;
        }
        
        if (obj.name == "THE NIGHTSTAND")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_nightstand"));
            else
                scr39_SplitString(scrString("use_nightstand_empty"));
            
            exit;
        }
        
        if (obj.name == "THE ROPE")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_rope"));
            else
                scr39_SplitString(scrString("look_rope_cut"));
            
            exit;
        }
        
        if (obj.name == "THE CEILING TRAPDOOR")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_ceiling_trapdoor"));
            else
                scr39_SplitString(scrString("look_ceiling_trapdoor_open"));
            
            exit;
        }
        
        if (obj.name == "THE VISE")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_vise"));
            else
                scr39_SplitString(scrString("look_vise_used"));
            
            exit;
        }
        
        if (obj.name == "THE MASTER BED")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_master_bed"));
            else
                scr39_SplitString(scrString("look_master_bed_open"));
            
            exit;
        }
        
        if (obj.name == "THE BUNDLE")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_bundle"));
            else if (obj.open == ITEM_OPEN)
                scr39_SplitString(scrString("look_bundle_open"));
            else
                scr39_SplitString(scrString("look_bundle_empty"));
            
            exit;
        }
        
        if (obj.name == "THE BURLAP SACK")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_burlap_sack"));
            else if (obj.open == ITEM_OPEN)
                scr39_SplitString(scrString("look_burlap_sack_open"));
            else
                scr39_SplitString(scrString("look_burlap_sack_empty"));
            
            exit;
        }
        
        if (obj.name == "THE CHINA CABINET")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_china_cabinet"));
            else if (obj.open == ITEM_OPEN)
                scr39_SplitString(scrString("look_china_cabinet_open"));
            else
                scr39_SplitString(scrString("look_china_cabinet_empty"));
            
            exit;
        }
        
        if (obj.name == "THE CHEST")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_chest"));
            else if (obj.open == ITEM_OPEN)
                scr39_SplitString(scrString("look_chest_open"));
            else
                scr39_SplitString(scrString("look_chest_empty"));
            
            exit;
        }
        
        if (obj.name == "THE GEAR BOX")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_gear_box"));
            else if (obj.open == ITEM_OPEN)
                scr39_SplitString(scrString("look_gear_box_open"));
            else
                scr39_SplitString(scrString("look_gear_box_fixed"));
            
            exit;
        }
        
        if (obj.name == "THE JEWELRY BOX")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_jewelry_box"));
            else if (obj.open == ITEM_OPEN)
                scr39_SplitString(scrString("look_jewelry_box_open"));
            else
                scr39_SplitString(scrString("look_jewelry_box_empty"));
            
            exit;
        }
        
        if (obj.name == "THE METAL BOX")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_metal_box"));
            else if (obj.open == ITEM_OPEN)
                scr39_SplitString(scrString("look_metal_box_open"));
            else
                scr39_SplitString(scrString("look_metal_box_empty"));
            
            exit;
        }
        
        if (obj.name == "THE LARGE PAINTING")
        {
            if (obj.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_large_painting"));
            else if (obj.open == ITEM_OPEN)
                scr39_SplitString(scrString("look_large_painting_removed"));
            else if (obj.open == 2)
                scr39_SplitString(scrString("look_large_painting_open"));
            else
                scr39_SplitString(scrString("look_large_painting_empty"));
            
            exit;
        }
        
        if (obj.name == "THE FLOATING OBJECT")
        {
            if (obj.state == 0)
                scr39_SplitString(scrString("look_floating_object"));
            else if (obj.state == 1)
                scr39_SplitString(scrString("look_floating_object_near"));
            else
                scr39_SplitString(scrString("look_floating_object_empty"));
            
            exit;
        }
        
        if (obj.name == "THE CANDELABRA")
        {
            if (obj.state == 0)
                scr39_SplitString(scrString("look_candelabra"));
            else if (obj.state == 1)
                scr39_SplitString(scrString("look_candelabra_lit"));
            else
                scr39_SplitString(scrString("look_candelabra_burnt"));
            
            exit;
        }
        
        if (obj.name == "THE BASIN")
        {
            if (obj.state == 0)
                scr39_SplitString(scrString("look_basin"));
            else if (obj.state == 1)
                scr39_SplitString(scrString("look_basin_drained"));
            else
                scr39_SplitString(scrString("look_basin_empty"));
            
            exit;
        }
        
        if (obj.name == "THE FIREPLACE")
        {
            if (obj.soaked == 0)
                scr39_SplitString(scrString("look_fireplace"));
            else if (obj.soaked == 1)
                scr39_SplitString(scrString("look_fireplace_soaked"));
            else if (obj.soaked == 2)
                scr39_SplitString(scrString("look_fireplace_burnt"));
            else
                scr39_SplitString(scrString("look_fireplace_empty"));
            
            exit;
        }
        
        if (obj.name == "THE PIANO")
        {
            if (obj.activated == 0)
                scr39_SplitString(scrString("look_piano"));
            else if (obj.activated == 1)
                scr39_SplitString(scrString("look_piano_music"));
            else
                scr39_SplitString(scrString("look_piano_broken"));
            
            exit;
        }
        
        if (obj.name == "THE BATHROOM SINK")
        {
            if (obj.state == 0)
                scr39_SplitString(scrString("look_bathroom_sink"));
            else if (obj.state == 1)
                scr39_SplitString(scrString("look_bathroom_sink_drained"));
            else
                scr39_SplitString(scrString("look_bathroom_sink_empty"));
            
            exit;
        }
        
        if (obj.name == "BACK ARROW")
        {
            if (_currRoom == ROOM_HALLWAY)
            {
                scr39_SplitString(scrString("look_back_to_starting"));
            }
            else if (_currRoom == ROOM_LIVING_ROOM)
            {
                scr39_SplitString(scrString("look_back_to_hallway"));
            }
            else if (_currRoom == ROOM_LIVING_ROOM_PORTRAIT)
            {
                scr39_SplitString(scrString("look_back_to_living"));
            }
            else if (_currRoom == ROOM_BATHROOM)
            {
                scr39_SplitString(scrString("look_back_to_hallway"));
            }
            else if (_currRoom == ROOM_BATHROOM_TUB)
            {
                scr39_SplitString(scrString("look_back_to_bathroom"));
            }
            else if (_currRoom == ROOM_FOYER)
            {
                scr39_SplitString(scrString("look_back_to_front"));
            }
            else if (_currRoom == ROOM_BEDROOM)
            {
                scr39_SplitString(scrString("look_back_to_hallway"));
            }
            else if (_currRoom == ROOM_DINING_ROOM)
            {
                scr39_SplitString(scrString("look_back_to_foyer"));
            }
            else if (_currRoom == ROOM_KITCHEN)
            {
                scr39_SplitString(scrString("look_back_to_dining"));
            }
            else if (_currRoom == ROOM_GARAGE)
            {
                scr39_SplitString(scrString("look_back_to_kitchen"));
            }
            else if (_currRoom == ROOM_POOL)
            {
                scr39_SplitString(scrString("look_back_to_kitchen"));
            }
            else if (_currRoom == ROOM_MAZE)
            {
                scr39_SplitString(scrString("look_back_to_entrance"));
            }
            else if (_currRoom == ROOM_MAZE_CLEARING)
            {
                scr39_SplitString(scrString("look_back_to_entrance"));
            }
            else if (_currRoom == ROOM_BACKYARD)
            {
                scr39_SplitString(scrString("look_towards_garden"));
            }
            else if (_currRoom == ROOM_SHED)
            {
                scr39_SplitString(scrString("look_back_to_backyard"));
            }
            else if (_currRoom == ROOM_GARDEN)
            {
                scr39_SplitString(scrString("look_back_to_frontyard"));
            }
            else if (_currRoom == ROOM_DOG)
            {
                scr39_SplitString(scrString("look_back_to_garden"));
            }
            else if (_currRoom == ROOM_FRONT_ENTRANCE)
            {
                scr39_SplitString(scrString("look_back_front_gate"));
            }
            else if (_currRoom == ROOM_CHILDRENS)
            {
                scr39_SplitString(scrString("look_back_to_foyer"));
            }
            else if (_currRoom == ROOM_HALLWAY_UPPER)
            {
                if (o39__Game.event_chair > 0)
                    scr39_SplitString(scrString("look_back_to_upper_bed"));
                else
                    scr39_SplitString(scrString("look_back_closed"));
            }
            else if (_currRoom == ROOM_BATHROOM_UPPER)
            {
                if (o39_aDoorBath2.open != ITEM_CLOSED)
                    scr39_SplitString(scrString("look_back_to_upper_hall"));
                else
                    scr39_SplitString(scrString("look_back_closed"));
            }
            else if (_currRoom == ROOM_LOUNGE)
            {
                scr39_SplitString(scrString("look_back_to_foyer"));
            }
            else if (_currRoom == ROOM_BEDROOM_UPPER)
            {
                scr39_SplitString(scrString("look_back_to_lounge"));
            }
            else if (_currRoom == ROOM_BALCONY)
            {
                scr39_SplitString(scrString("look_back_to_upper_bed"));
            }
            else if (_currRoom == ROOM_STUDY)
            {
                scr39_SplitString(scrString("look_back_to_upper_bed"));
            }
            else if (_currRoom == ROOM_STUDY_COMPUTER)
            {
                scr39_SplitString(scrString("look_back_to_study"));
            }
            else if (_currRoom == ROOM_ATTIC)
            {
                scr39_SplitString(scrString("look_back_to_upper_hall"));
            }
            else if (_currRoom == ROOM_BASEMENT)
            {
                scr39_SplitString(scrString("look_back_to_backyard"));
            }
            else if (_currRoom == ROOM_FINAL)
            {
                scr39_SplitString(scrString("look_back_final"));
            }
            
            exit;
        }
        
        scr39_SplitString(scr39_ItemGetDesc(obj.name));
        exit;
    }
    
    if (_currRoom == ROOM_STARTING)
    {
        if (scrPointInBox(x, y, 65, 121, 158, 150))
            scr39_SplitString(scrString("look_mattress"));
        else if (scrPointInBox(x, y, 267, 25, 291, 93))
            scr39_SplitString(scrString("look_starting_window"));
        else if (scrPointInBox(x, y, 184, 22, 197, 48))
            scr39_SplitString(scrString("look_starting_light"));
        else
            scr39_SplitString(scrString("look_starting_room"));
        
        exit;
    }
    
    if (_currRoom == ROOM_HALLWAY)
    {
        if (scrPointInBox(x, y, 455, 25, 479, 145))
        {
            scr39_SplitString(scrString("look_hallway_to_living"));
        }
        else if (scrPointInBox(x, y, 484, 90, 510, 137))
        {
            scr39_SplitString(scrString("look_hallway_stand"));
        }
        else if (scrPointInBox(x, y, 487, 52, 497, 76))
        {
            scr39_SplitString(scrString("look_hallway_picture"));
        }
        else if (scrPointInBox(x, y, 510, 57, 524, 130))
        {
            scr39_SplitString(scrString("look_blockage"));
        }
        else if (scrPointInBox(x, y, 552, 14, 583, 25))
        {
            scr39_SplitString(strCeilingLamp);
        }
        else if (scrPointInBox(x, y, 535, 66, 594, 122))
        {
            scr39_SplitString(scrString("look_hallway_stairs"));
        }
        else if (scrPointInBox(x, y, 603, 52, 620, 127))
        {
            if (scr39_RoomHasVisited(ROOM_BEDROOM))
                scr39_SplitString(scrString("look_hallway_to_bedroom"));
            else
                scr39_SplitString(scrStringExt("look_wooden_door", 0, 0, 0));
        }
        else if (scrPointInBox(x, y, 638, 25, 663, 137))
        {
            if (scr39_RoomHasVisited(ROOM_BATHROOM))
                scr39_SplitString(scrString("look_hallway_to_bathroom"));
            else
                scr39_SplitString(scrStringExt("look_wooden_door", 0, 0, 0));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_LIVING_ROOM)
    {
        if (scrPointInBox(x, y, 936, 48, 960, 64))
        {
            muteBGM();
            o39__Game.lastRoom = _currRoom;
            scr39_GotoRoom(ROOM_LIVING_ROOM_PORTRAIT, GOTO_ROOM_STYLE_ZOOM);
        }
        else if (scrPointInBox(x, y, 774, 98, 825, 150))
        {
            scr39_SplitString(scrString("look_living_tv"));
        }
        else if (scrPointInBox(x, y, 795, 38, 819, 80))
        {
            scr39_SplitString(scrString("look_living_pictures"));
        }
        else if (scrPointInBox(x, y, 825, 27, 854, 136))
        {
            if (o39_aDoorVines.open == ITEM_CLOSED)
                scr39_SplitString(scrString("look_living_to_sun"));
            else
                scr39_SplitString(scrString("look_living_to_sun_open"));
        }
        else if (scrPointInBox(x, y, 859, 54, 912, 129))
        {
            if (instance_exists(o39_aCurtains))
                scr39_SplitString(strWindow);
            else
                scr39_SplitString(scrString("look_torn_curtains"));
        }
        else if (scrPointInBox(x, y, 984, 125, 1045, 150))
        {
            scr39_SplitString(scrString("look_coffee_table"));
        }
        else if (scrPointInBox(x, y, 981, 54, 1034, 125))
        {
            if (instance_exists(o39_aCurtains))
                scr39_SplitString(strWindow);
            else
                scr39_SplitString(scrString("look_torn_curtains"));
        }
        else if (scrPointInBox(x, y, 1048, 41, 1063, 134))
        {
            scr39_SplitString(scrString("look_living_to_foyer"));
        }
        else if (scrPointInBox(x, y, 1089, 19, 1143, 92))
        {
            scr39_SplitString(scrString("look_living_painting"));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_LIVING_ROOM_PORTRAIT)
    {
        scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        exit;
    }
    
    if (_currRoom == ROOM_BATHROOM)
    {
        if (scrPointInBox(x, y, 1598, 100, 1654, 151))
            scr39_SplitString(scrString("look_toilet"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_BATHROOM_TUB)
    {
        if (o39_aHand.open == ITEM_CLOSED)
            scr39_SplitString(scrString("look_tub_mummy"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_FOYER)
    {
        if (scrPointInBox(x, y, 171, 230, 214, 264))
        {
            scr39_SplitString(scrString("look_chandelier"));
        }
        else if (scrPointInBox(x, y, 52, 304, 85, 375))
        {
            scr39_SplitString(scrString("look_foyer_to_dining"));
        }
        else if (scrPointInBox(x, y, 176, 312, 204, 340))
        {
            scr39_SplitString(scrString("look_blockage"));
        }
        else if (scrPointInBox(x, y, 300, 304, 333, 375))
        {
            scr39_SplitString(scrString("look_foyer_to_living"));
        }
        else if (scrPointInBox(x, y, 99, 239, 116, 288))
        {
            if (scr39_RoomHasVisited(ROOM_CHILDRENS))
                scr39_SplitString(scrString("look_foyer_to_childrens"));
            else
                scr39_SplitString(scrString("look_upper_door_closed"));
        }
        else if (scrPointInBox(x, y, 182, 265, 204, 288))
        {
            if (scr39_RoomHasVisited(ROOM_HALLWAY_UPPER))
                scr39_SplitString(scrString("look_foyer_to_upper_hall_2"));
            else
                scr39_SplitString(scrString("look_foyer_to_upper_hall"));
        }
        else if (scrPointInBox(x, y, 311, 230, 341, 274))
        {
            if (scr39_RoomHasVisited(ROOM_LOUNGE))
                scr39_SplitString(scrString("look_foyer_to_lounge"));
            else
                scr39_SplitString(scrString("look_upper_door_closed_r"));
        }
        else if (scrPointInBox(x, y, 154, 321, 177, 357))
        {
            scr39_SplitString(scrString("look_foyer_nook"));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_BEDROOM)
    {
        if (scrPointInBox(x, y, 524, 300, 622, 355))
        {
            scr39_SplitString(scrString("look_bedroom_bed"));
        }
        else if (scrPointInBox(x, y, 622, 332, 337, 355))
        {
            scr39_SplitString(scrString("look_bedroom_bed"));
        }
        else if (scrPointInBox(x, y, 626, 289, 652, 308))
        {
            scr39_SplitString(scrString("look_bedroom_lamp"));
        }
        else if (scrPointInBox(x, y, 622, 307, 656, 331))
        {
            scr39_SplitString(scrString("look_bedroom_stand"));
        }
        else if (scrPointInBox(x, y, 471, 278, 514, 332))
        {
            if (instance_exists(o39_aBedPlant))
                scr39_SplitString(scrString("look_houseplant"));
            else
                scr39_SplitString(scrString("look_houseplant_destroyed"));
        }
        else if (scrPointInBox(x, y, 709, 275, 741, 317))
        {
            scr39_SplitString(scrString("look_bedroom_mirror"));
        }
        else if (scrPointInBox(x, y, 561, 238, 590, 247))
        {
            scr39_SplitString(strCeilingLamp);
        }
        else if (scrPointInBox(x, y, 516, 273, 540, 299) || scrPointInBox(x, y, 615, 273, 648, 288) || scrPointInBox(x, y, 615, 289, 626, 298))
        {
            scr39_SplitString(scrString("look_bedroom_pictures"));
        }
        else if (scrPointInBox(x, y, 551, 268, 602, 302) || scrPointInBox(x, y, 671, 261, 705, 325))
        {
            scr39_SplitString(strWindow);
        }
        else if (scrPointInBox(x, y, 682, 328, 696, 346))
        {
            scr39_SplitString(scrString("look_bedroom_trash"));
        }
        else if (scrPointInBox(x, y, 408, 272, 469, 368))
        {
            scr39_SplitString(scrString("look_standing_closet_empty"));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_SUN_ROOM)
    {
        if (scrPointInBox(x, y, 941, 317, 998, 355))
            scr39_SplitString(scrString("look_patio_set"));
        else if (scrPointInBox(x, y, 378, 265, 988, 282))
            scr39_SplitString(scrString("look_sunroom_lamp"));
        else if (scrPointInBox(x, y, 968, 312, 979, 317))
            scr39_SplitString(scrString("look_teacup"));
        else if (scrPointInBox(x, y, 792, 248, 840, 376))
            scr39_SplitString(scrString("look_sunroom_to_garden"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_DINING_ROOM)
    {
        if (scrPointInBox(x, y, 1272, 312, 1416, 354))
            scr39_SplitString(scrString("look_dining_table"));
        else if (scrPointInBox(x, y, 1326, 255, 1361, 272))
            scr39_SplitString(scrString("look_dining_lamp"));
        else if (scrPointInBox(x, y, 1272, 272, 1295, 312) || scrPointInBox(x, y, 1304, 272, 1328, 312) || scrPointInBox(x, y, 1360, 272, 1384, 312) || scrPointInBox(x, y, 1392, 272, 1415, 312))
            scr39_SplitString(scrString("look_modern_art"));
        else if (scrPointInBox(x, y, 1158, 289, 1190, 375) || scrPointInBox(x, y, 1251, 289, 1272, 331))
            scr39_SplitString(scrString("look_houseplant"));
        else if (scrPointInBox(x, y, 1216, 298, 1241, 349))
            scr39_SplitString(scrString("look_dining_plant"));
        else if (scrPointInBox(x, y, 1190, 255, 1215, 331) || scrPointInBox(x, y, 1166, 244, 1189, 289) || scrPointInBox(x, y, 1224, 260, 1240, 298) || scrPointInBox(x, y, 1240, 265, 1250, 312))
            scr39_SplitString(strWindow);
        else if (scrPointInBox(x, y, 1487, 260, 1510, 354))
            scr39_SplitString(scrString("look_dining_to_kitchen"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_KITCHEN)
    {
        if (scrPointInBox(x, y, 1542, 321, 1619, 353) || scrPointInBox(x, y, 1542, 353, 1590, 372))
        {
            scr39_SplitString(scrString("look_kitchen_counter"));
        }
        else if (scrPointInBox(x, y, 1619, 264, 1642, 339))
        {
            if (scr39_RoomHasVisited(ROOM_GARAGE))
                scr39_SplitString(scrString("look_kitchen_to_garage"));
            else
                scr39_SplitString(scrString("look_closed_metal_door"));
        }
        else if (scrPointInBox(x, y, 1651, 268, 1677, 298))
        {
            scr39_SplitString(scrString("look_decorative_plates"));
        }
        else if (scrPointInBox(x, y, 1707, 301, 1744, 312) || scrPointInBox(x, y, 1682, 305, 1706, 334) || scrPointInBox(x, y, 1745, 305, 1766, 334))
        {
            scr39_SplitString(scrString("look_kitchen_unit"));
        }
        else if (scrPointInBox(x, y, 1707, 313, 1744, 334))
        {
            scr39_SplitString(scrString("look_kitchen_under_sink"));
        }
        else if (scrPointInBox(x, y, 1713, 239, 1742, 247))
        {
            scr39_SplitString(strCeilingLamp);
        }
        else if (scrPointInBox(x, y, 1771, 272, 1799, 328))
        {
            scr39_SplitString(scrString("look_kitchen_to_backyard"));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_GARAGE)
    {
        if (scrPointInBox(x, y, 1926, 292, 1942, 310))
            scr39_SplitString(scrString("look_garage_button"));
        else if (scrPointInBox(x, y, 2012, 320, 2212, 362) || scrPointInBox(x, y, 2072, 303, 2167, 320))
            scr39_SplitString(scrString("look_car"));
        else if (scrPointInBox(x, y, 2174, 307, 2197, 320))
            scr39_SplitString(scrString("look_garage_trash"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_POOL)
    {
        if (scrPointInBox(x, y, 48, 547, 174, 560) || scrPointInBox(x, y, 26, 561, 234, 599))
            scr39_SplitString(scrString("look_pool"));
        else if (scrPointInBox(x, y, 333, 507, 378, 599))
            scr39_SplitString(scrString("look_backyard_continues"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_MAZE_ENTRANCE)
    {
        if (scrPointInBox(x, y, 557, 506, 594, 546))
            scr39_SplitString(scrString("look_maze_entrance"));
        else if (scrPointInBox(x, y, 391, 507, 436, 599))
            scr39_SplitString(scrString("look_maze_to_pool"));
        else if (scrPointInBox(x, y, 717, 507, 761, 599))
            scr39_SplitString(scrString("look_backyard_continues"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_MAZE)
    {
        if (scrPointInBox(x, y, 874, 482, 893, 584) || scrPointInBox(x, y, 939, 491, 980, 560) || scrPointInBox(x, y, 1026, 482, 1044, 584))
            scr39_SplitString(scrString("look_maze_passage"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_MAZE_CLEARING)
    {
        if (scrPointInBox(x, y, 1316, 464, 1368, 573))
            scr39_SplitString(scrString("look_clearing_statue"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_BACKYARD)
    {
        if (scrPointInBox(x, y, 1542, 454, 1645, 598))
            scr39_SplitString(scrString("look_backyard_house"));
        else if (scrPointInBox(x, y, 1792, 499, 1864, 564))
            scr39_SplitString(scrString("look_backyard_shed"));
        else if (scrPointInBox(x, y, 1646, 507, 1691, 564))
            scr39_SplitString(scrString("look_backyard_to_maze"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_SHED)
    {
        if (scrPointInBox(x, y, 2001, 538, 2070, 598))
            scr39_SplitString(scrString("look_shed_workbench"));
        else if (scrPointInBox(x, y, 2097, 483, 2124, 516))
            scr39_SplitString(scrString("look_shed_growth"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_GARDEN)
    {
        if (scrPointInBox(x, y, 423, 690, 556, 807))
        {
            scr39_SplitString(scrString("look_garden_sunroom"));
        }
        else if (scrPointInBox(x, y, 557, 744, 607, 782))
        {
            scr39_SplitString(scrString("look_garden_to_backyard"));
        }
        else if (scrPointInBox(x, y, 608, 690, 687, 764) || scrPointInBox(x, y, 640, 765, 665, 796))
        {
            scr39_SplitString(scrString("look_garden_tree"));
        }
        else if (scrPointInBox(x, y, 648, 800, 712, 816))
        {
            muteBGM();
            o39__Game.lastRoom = _currRoom;
            scr39_GotoRoom(ROOM_DOG, GOTO_ROOM_STYLE_ZOOM);
        }
        else if (scrPointInBox(x, y, 716, 765, 762, 796))
        {
            scr39_SplitString(scrString("look_garden_flowers"));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_DOG)
    {
        scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        exit;
    }
    
    if (_currRoom == ROOM_FRONT_ENTRANCE)
    {
        if (scrPointInBox(x, y, 1184, 759, 1245, 792))
            scr39_SplitString(scrString("look_front_garage"));
        else if (scrPointInBox(x, y, 1336, 766, 1352, 783))
            scr39_SplitString(scrString("look_front_door"));
        else if (scrPointInBox(x, y, 1464, 745, 1483, 806))
            scr39_SplitString(scrString("look_front_statue"));
        else if (scrPointInBox(x, y, 1484, 745, 1529, 791))
            scr39_SplitString(scrString("look_front_to_garden"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_CHILDRENS)
    {
        if (scrPointInBox(x, y, 1542, 705, 1580, 782) || scrPointInBox(x, y, 1610, 719, 1633, 762) || scrPointInBox(x, y, 1655, 727, 1684, 750) || scrPointInBox(x, y, 1766, 726, 1790, 736) || scrPointInBox(x, y, 1780, 737, 1790, 760))
            scr39_SplitString(strWindowBoarded);
        else if (scrPointInBox(x, y, 1575, 768, 1592, 790))
            scr39_SplitString(scrString("look_childrens_bear"));
        else if (scrPointInBox(x, y, 1615, 762, 1661, 793) || scrPointInBox(x, y, 1700, 762, 1747, 793))
            scr39_SplitString(scrString("look_childrens_beds"));
        else if (scrPointInBox(x, y, 1714, 688, 1741, 696))
            scr39_SplitString(strCeilingLamp);
        else if (scrPointInBox(x, y, 1685, 739, 1695, 758))
            scr39_SplitString(scrString("look_childrens_lamp"));
        else if (scrPointInBox(x, y, 1701, 717, 1750, 752) || scrPointInBox(x, y, 1852, 705, 1893, 744))
            scr39_SplitString(scrString("look_childrens_posters"));
        else if (scrPointInBox(x, y, 1790, 714, 1835, 780))
            scr39_SplitString(scrString("look_childrens_to_hallway"));
        else if (scrPointInBox(x, y, 1842, 752, 1893, 813))
            scr39_SplitString(scrString("look_childrens_desk"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_HALLWAY_UPPER)
    {
        if (scrPointInBox(x, y, 1940, 688, 2008, 804) || scrPointInBox(x, y, 2052, 725, 2072, 761) || scrPointInBox(x, y, 2171, 720, 2202, 761))
        {
            scr39_SplitString(scrString("look_upper_hall_paintings"));
        }
        else if (scrPointInBox(x, y, 2021, 696, 2049, 823))
        {
            scr39_SplitString(scrString("look_upper_hall_to_foyer"));
        }
        else if (scrPointInBox(x, y, 2072, 711, 2088, 770))
        {
            scr39_SplitString(scrString("look_upper_hall_to_childrens"));
        }
        else if (scrPointInBox(x, y, 2109, 692, 2123, 720))
        {
            scr39_SplitString(strCeilingLamp);
        }
        else if (scrPointInBox(x, y, 2108, 722, 2120, 740))
        {
            scr39_SplitString(strWindowBoarded);
        }
        else if (scrPointInBox(x, y, 2129, 720, 2140, 755))
        {
            scr39_SplitString(scrString("look_upper_hall_to_attic"));
        }
        else if (scrPointInBox(x, y, 2154, 711, 2171, 788))
        {
            if (scr39_RoomHasVisited(ROOM_PLAYROOM))
                scr39_SplitString(scrString("look_upper_hall_to_playroom"));
            else
                scr39_SplitString(scrStringExt("look_wooden_door", 0, 0, 0));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_PLAYROOM)
    {
        if (scrPointInBox(x, y, 25, 1015, 61, 1045))
        {
            scr39_SplitString(scrString("look_playroom_truck"));
        }
        else if (scrPointInBox(x, y, 47, 922, 76, 1015))
        {
            scr39_SplitString(scrString("look_playroom_to_hallway"));
        }
        else if (scrPointInBox(x, y, 114, 998, 158, 1008))
        {
            scr39_SplitString(scrString("look_playroom_crayons"));
        }
        else if (scrPointInBox(x, y, 175, 961, 210, 1008))
        {
            if (instance_exists(o39_aToyBear))
                scr39_SplitString(scrString("look_playroom_bear"));
            else
                scr39_SplitString(scrString("look_playroom_bear_torn"));
        }
        else if (scrPointInBox(x, y, 175, 910, 210, 922))
        {
            scr39_SplitString(strCeilingLamp);
        }
        else if (scrPointInBox(x, y, 210, 982, 226, 998))
        {
            scr39_SplitString(scrString("look_playroom_ball"));
        }
        else if (scrPointInBox(x, y, 207, 950, 233, 982) || scrPointInBox(x, y, 288, 948, 309, 981) || scrPointInBox(x, y, 339, 928, 378, 1006))
        {
            scr39_SplitString(strWindowBoarded);
        }
        else if (scrPointInBox(x, y, 233, 958, 267, 1008))
        {
            scr39_SplitString(scrString("look_playroom_horse"));
        }
        else if (scrPointInBox(x, y, 240, 922, 282, 957))
        {
            scr39_SplitString(scrString("look_playroom_mobile"));
        }
        else if (scrPointInBox(x, y, 230, 1012, 272, 1029) || scrPointInBox(x, y, 272, 1022, 291, 1039))
        {
            scr39_SplitString(scrString("look_playroom_blocks"));
        }
        else if (scrPointInBox(x, y, 277, 981, 339, 1022))
        {
            scr39_SplitString(scrString("look_playroom_toybox"));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_BATHROOM_UPPER)
    {
        if (scrPointInBox(x, y, 477, 984, 497, 1019))
            scr39_SplitString(scrString("look_toilet"));
        else if (scrPointInBox(x, y, 582, 989, 706, 1047))
            scr39_SplitString(scrString("look_upper_bath_counter"));
        else if (scrPointInBox(x, y, 662, 977, 680, 989))
            scr39_SplitString(scrString("look_upper_bath_faucet"));
        else if (scrPointInBox(x, y, 614, 902, 706, 971))
            scr39_SplitString(scrString("look_upper_bath_mirror"));
        else if (scrPointInBox(x, y, 511, 931, 582, 1020))
            scr39_SplitString(scrString("look_upper_bath_shower"));
        else if (scrPointInBox(x, y, 481, 951, 497, 977))
            scr39_SplitString(strWindowBoarded);
        else if (scrPointInBox(x, y, 589, 931, 607, 989))
            scr39_SplitString(scrString("look_upper_bath_to_study"));
        else if (scrPointInBox(x, y, 446, 974, 463, 999))
            scr39_SplitString(scrString("look_upper_bath_towel"));
        else if (scrPointInBox(x, y, 446, 941, 469, 966))
            scr39_SplitString(scrString("look_upper_bath_pictures"));
        else if (scrPointInBox(x, y, 463, 992, 475, 1005))
            scr39_SplitString(scrString("look_upper_bath_paper"));
        else if (scrPointInBox(x, y, 511, 1020, 542, 1035))
            scr39_SplitString(scrString("look_upper_bath_glass"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_LOUNGE)
    {
        if (scrPointInBox(x, y, 778, 984, 804, 1045))
        {
            scr39_SplitString(scrString("look_lounge_cue_rack"));
        }
        else if (scrPointInBox(x, y, 788, 928, 814, 968))
        {
            scr39_SplitString(scrString("look_lounge_picture"));
        }
        else if (scrPointInBox(x, y, 892, 940, 923, 993) || scrPointInBox(x, y, 997, 940, 1015, 993) || scrPointInBox(x, y, 1065, 940, 1078, 978) || scrPointInBox(x, y, 1110, 927, 1147, 964))
        {
            scr39_SplitString(strWindowBoarded);
        }
        else if (scrPointInBox(x, y, 945, 913, 973, 927))
        {
            scr39_SplitString(strCeilingLamp);
        }
        else if (scrPointInBox(x, y, 932, 940, 985, 993))
        {
            scr39_SplitString(scrString("look_lounge_unit"));
        }
        else if (scrPointInBox(x, y, 904, 993, 1015, 1039))
        {
            scr39_SplitString(scrString("look_lounge_pool_table"));
        }
        else if (scrPointInBox(x, y, 1015, 952, 1065, 993))
        {
            if (instance_exists(o39_aLoungePlant))
                scr39_SplitString(scrString("look_houseplant"));
            else
                scr39_SplitString(scrString("look_houseplant_destroyed"));
        }
        else if (scrPointInBox(x, y, 1041, 993, 1110, 1036) || scrPointInBox(x, y, 1065, 978, 1110, 993))
        {
            scr39_SplitString(scrString("look_lounge_couch"));
        }
        else if (scrPointInBox(x, y, 1078, 913, 1105, 968))
        {
            scr39_SplitString(scrString("look_lounge_trophy"));
        }
        else if (scrPointInBox(x, y, 1110, 964, 1147, 1039))
        {
            scr39_SplitString(scrString("look_lounge_case"));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_BEDROOM_UPPER)
    {
        if (scrPointInBox(x, y, 1177, 936, 1209, 986))
        {
            scr39_SplitString(scrString("look_upper_bed_mirror"));
        }
        else if (scrPointInBox(x, y, 1209, 974, 1219, 986))
        {
            scr39_SplitString(scrString("look_upper_bed_cologne"));
        }
        else if (scrPointInBox(x, y, 1162, 945, 1177, 967) || scrPointInBox(x, y, 1219, 950, 1232, 967))
        {
            scr39_SplitString(scrString("look_upper_bed_lamps"));
        }
        else if (scrPointInBox(x, y, 1232, 936, 1253, 1008))
        {
            if (scr39_RoomHasVisited(ROOM_HALLWAY_UPPER))
                scr39_SplitString(scrString("look_upper_bed_to_hallway"));
            else
                scr39_SplitString(scrStringExt("look_wooden_door", 0, 0, 0));
        }
        else if (scrPointInBox(x, y, 1292, 940, 1321, 1000))
        {
            if (scr39_RoomHasVisited(ROOM_STUDY))
                scr39_SplitString(scrString("look_upper_bed_to_study"));
            else
                scr39_SplitString(scrStringExt("look_wooden_door", 0, 0, 0));
        }
        else if (scrPointInBox(x, y, 1259, 952, 1288, 1000))
        {
            scr39_SplitString(scrString("look_houseplant"));
        }
        else if (scrPointInBox(x, y, 1328, 952, 1352, 1000))
        {
            scr39_SplitString(scrString("look_upper_bed_shelf"));
        }
        else if (scrPointInBox(x, y, 1315, 905, 1381, 936))
        {
            scr39_SplitString(scrString("look_upper_bed_fan"));
        }
        else if (scrPointInBox(x, y, 1360, 936, 1384, 1000) || scrPointInBox(x, y, 1384, 936, 1423, 986))
        {
            scr39_SplitString(scrString("look_upper_bed_closet"));
        }
        else if (scrPointInBox(x, y, 1384, 986, 1495, 1030) || scrPointInBox(x, y, 1460, 960, 1505, 1000))
        {
            scr39_SplitString(scrString("look_upper_bed_bed"));
        }
        else if (scrPointInBox(x, y, 1432, 936, 1460, 986))
        {
            scr39_SplitString(scrString("look_upper_bed_to_balcony"));
        }
        else if (scrPointInBox(x, y, 1505, 986, 1518, 1000))
        {
            scr39_SplitString(scrString("look_upper_bed_clock"));
        }
        else if (scrPointInBox(x, y, 1518, 962, 1530, 1000))
        {
            scr39_SplitString(scrString("look_bedroom_lamp"));
        }
        else
        {
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        }
        
        exit;
    }
    
    if (_currRoom == ROOM_BALCONY)
    {
        if (scrPointInBox(x, y, 1600, 974, 1637, 1040))
            scr39_SplitString(scrString("look_trapdoor"));
        else if (scrPointInBox(x, y, 1637, 956, 1659, 1011))
            scr39_SplitString(scrString("look_balcony_plant"));
        else if (scrPointInBox(x, y, 1720, 956, 1733, 1003))
            scr39_SplitString(scrString("look_rope"));
        else if (scrPointInBox(x, y, 1800, 974, 1813, 1011))
            scr39_SplitString(scrString("look_balcony_ashtray"));
        else if (scrPointInBox(x, y, 1792, 1011, 1819, 1040))
            scr39_SplitString(scrString("look_balcony_chair"));
        else if (scrPointInBox(x, y, 1819, 994, 1880, 1040))
            scr39_SplitString(scrString("look_balcony_table"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_STUDY)
    {
        if (scrPointInBox(x, y, 1971, 925, 2023, 1040))
            scr39_SplitString(scrString("look_study_bookcase"));
        else if (scrPointInBox(x, y, 2040, 968, 2084, 1012))
            scr39_SplitString(scrString("look_study_chair"));
        else if (scrPointInBox(x, y, 2045, 940, 2074, 969) || scrPointInBox(x, y, 2209, 936, 2233, 952) || scrPointInBox(x, y, 2262, 924, 2298, 969))
            scr39_SplitString(strWindow);
        else if (scrPointInBox(x, y, 2079, 944, 2097, 969))
            scr39_SplitString(scrString("look_study_painting"));
        else if (scrPointInBox(x, y, 2107, 949, 2128, 977))
            scr39_SplitString(scrString("look_study_globe"));
        else if (scrPointInBox(x, y, 2131, 945, 2166, 1012))
            scr39_SplitString(scrString("look_study_shelf"));
        else if (scrPointInBox(x, y, 2152, 932, 2182, 945))
            scr39_SplitString(scrString("look_study_ship"));
        else if (scrPointInBox(x, y, 2166, 969, 2277, 1036) || scrPointInBox(x, y, 2209, 952, 2233, 969))
            scr39_SplitString(scrString("look_study_computer"));
        else if (scrPointInBox(x, y, 2242, 944, 2253, 952))
            scr39_SplitString(scrString("look_study_lamp"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_STUDY_COMPUTER)
    {
        if (scrPointInBox(x, y, 63, 1127, 112, 1136))
            scr39_SplitString(scrString("look_computer_menu"));
        else if (scrPointInBox(x, y, 287, 1145, 315, 1168))
            scr39_SplitString(scrString("look_computer_icon"));
        else if (scrPointInBox(x, y, 70, 1145, 231, 1240) || scrPointInBox(x, y, 119, 1240, 247, 1248) || scrPointInBox(x, y, 231, 1183, 247, 1240))
            scr39_SplitString(scrString("look_computer_windows"));
        else
            scr39_SplitString(scrString("look_computer_room"));
        
        exit;
    }
    
    if (_currRoom == ROOM_ATTIC)
    {
        if (scrPointInBox(x, y, 390, 1166, 496, 1239))
            scr39_SplitString(scrString("look_attic_mannequins"));
        else if (scrPointInBox(x, y, 496, 1181, 517, 1224) || scrPointInBox(x, y, 670, 1171, 750, 1219))
            scr39_SplitString(scrString("look_attic_boxes"));
        else if (scrPointInBox(x, y, 521, 1177, 553, 1219))
            scr39_SplitString(scrString("look_attic_chair"));
        else if (scrPointInBox(x, y, 553, 1159, 569, 1193))
            scr39_SplitString(strWindow);
        else if (scrPointInBox(x, y, 598, 1193, 670, 1219))
            scr39_SplitString(scrString("look_attic_piano"));
        else if (scrPointInBox(x, y, 690, 1219, 750, 1254))
            scr39_SplitString(scrString("look_attic_chest"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_BASEMENT)
    {
        if (scrPointInBox(x, y, 795, 1176, 824, 1218))
            scr39_SplitString(scrString("look_basement_fusebox"));
        else if (scrPointInBox(x, y, 774, 1218, 824, 1271))
            scr39_SplitString(scrString("look_basement_boxes"));
        else if (scrPointInBox(x, y, 824, 1165, 878, 1240))
            scr39_SplitString(scrString("look_basement_shelf"));
        else if (scrPointInBox(x, y, 880, 1158, 927, 1226))
            scr39_SplitString(scrString("look_basement_stairs"));
        else if (scrPointInBox(x, y, 927, 1218, 949, 1232))
            scr39_SplitString(scrString("look_basement_clothes"));
        else if (scrPointInBox(x, y, 1025, 1176, 1048, 1230))
            scr39_SplitString(scrString("look_basement_heater"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
    
    if (_currRoom == ROOM_FINAL)
    {
        if (scrPointInBox(x, y, 1705, 1170, 1741, 1227))
            scr39_SplitString(scrString("look_final_core"));
        else
            scr39_SplitString(o39__Game.roomDesc[_currRoom]);
        
        exit;
    }
}
