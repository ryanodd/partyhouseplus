function scr39_CursorMove(arg0)
{
    obj = instance_position(x, y, o39__ActiveObject);
    
    if (verify(obj))
    {
        if (obj.isDoor && obj.active)
        {
            if (obj.open == ITEM_CLOSED)
            {
                o39__Game.state = STATE_TEXT;
                
                if (obj.name == "THE CEILING TRAPDOOR")
                {
                    scr39_SplitString(scrStringExt("move_trapdoor_up", 0, 0, 0));
                }
                else if (obj.name == "THE WOODEN DOOR")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_wooden_door"));
                }
                else if (obj.name == "THE HALLWAY DOOR")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_hallway_door"));
                }
                else if (obj.name == "THE DARKNESS")
                {
                    scr39_SplitString(scrString("move_darkness"));
                }
                else if (obj.name == "THE GARAGE DOOR")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_garage_door"));
                }
                else if (obj.name == "THE METAL GATE")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_metal_gate"));
                }
                else if (obj.name == "THE BASEMENT DOOR")
                {
                    scrSfx(o39__Game.soundUnlockB, 50);
                    scr39_SplitString(scrString("move_basement_door"));
                    
                    with (obj)
                        open = ITEM_OPEN;
                    
                    with (o39_aDoorBase)
                        open = ITEM_OPEN;
                    
                    scrSaveGame(0);
                }
                else if (obj.name == "THE BULKHEAD DOOR")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_bulkhead_door"));
                }
                else if (obj.name == "THE SUNROOM DOOR")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_sunroom_door"));
                }
                else if (obj.name == "THE LOUNGE DOOR")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_lounge_door"));
                }
                else if (obj.name == "THE BOOKCASE")
                {
                    scr39_SplitString(scrString("move_bookcase"));
                }
                else if (obj.name == "THE FRONT DOOR")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_front_door"));
                }
                else if (obj.name == "THE GARAGE")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_garage_door"));
                }
                else if (obj.name == "THE METAL DOOR")
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_metal_door"));
                }
                else
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    scr39_SplitString(scrString("move_door_default"));
                }
            }
            else
            {
                o39__Game.killerActive = true;
                scr39_GotoRoom(obj.nextRoom, GOTO_ROOM_STYLE_WALK);
            }
        }
        else if (obj.name == "BACK ARROW")
        {
            if (o39__Game.currRoom == ROOM_HALLWAY)
            {
                scr39_GotoRoom(ROOM_STARTING, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_LIVING_ROOM)
            {
                scr39_GotoRoom(ROOM_HALLWAY, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_LIVING_ROOM_PORTRAIT)
            {
                scr39_GotoRoom(ROOM_LIVING_ROOM, GOTO_ROOM_STYLE_ZOOM);
            }
            else if (o39__Game.currRoom == ROOM_BATHROOM)
            {
                scr39_GotoRoom(ROOM_HALLWAY, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_BATHROOM_TUB)
            {
                scr39_GotoRoom(ROOM_BATHROOM, GOTO_ROOM_STYLE_ZOOM);
            }
            else if (o39__Game.currRoom == ROOM_FOYER)
            {
                if (o39_aDoorFront.open == ITEM_OPEN)
                {
                    scr39_GotoRoom(ROOM_FRONT_ENTRANCE, GOTO_ROOM_STYLE_WALK);
                }
                else
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    o39__Game.state = STATE_TEXT;
                    scr39_SplitString(scrString("move_blocking_other_side"));
                }
            }
            else if (o39__Game.currRoom == ROOM_BEDROOM)
            {
                scr39_GotoRoom(ROOM_HALLWAY, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_DINING_ROOM)
            {
                scr39_GotoRoom(ROOM_FOYER, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_KITCHEN)
            {
                scr39_GotoRoom(ROOM_DINING_ROOM, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_GARAGE)
            {
                scr39_GotoRoom(ROOM_KITCHEN, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_POOL)
            {
                scr39_GotoRoom(ROOM_KITCHEN, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_MAZE)
            {
                scr39_GotoRoom(ROOM_MAZE_ENTRANCE, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_MAZE_CLEARING)
            {
                scr39_GotoRoom(ROOM_MAZE_ENTRANCE, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_BACKYARD)
            {
                scr39_GotoRoom(ROOM_GARDEN, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_SHED)
            {
                scr39_GotoRoom(ROOM_BACKYARD, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_GARDEN)
            {
                scr39_GotoRoom(ROOM_FRONT_ENTRANCE, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_DOG)
            {
                scr39_GotoRoom(ROOM_GARDEN, GOTO_ROOM_STYLE_ZOOM);
            }
            else if (o39__Game.currRoom == ROOM_FRONT_ENTRANCE)
            {
                scrSfx(o39__Game.soundLocked, 50);
                o39__Game.state = STATE_TEXT;
                scr39_SplitString(scrString("move_iron_gate"));
            }
            else if (o39__Game.currRoom == ROOM_CHILDRENS)
            {
                scr39_GotoRoom(ROOM_FOYER, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_HALLWAY_UPPER)
            {
                if (!instance_exists(o39_aChairBlock))
                {
                    scr39_GotoRoom(ROOM_BEDROOM_UPPER, GOTO_ROOM_STYLE_WALK);
                }
                else
                {
                    scrSfx(o39__Game.soundLocked, 50);
                    o39__Game.state = STATE_TEXT;
                    scr39_SplitString(scrString("move_blocking_other_side"));
                }
            }
            else if (o39__Game.currRoom == ROOM_BATHROOM_UPPER)
            {
                if (o39_aDoorBath2.open == ITEM_CLOSED)
                {
                    scrSfx(o39__Game.soundUnlockB, 30);
                    o39__Game.state = STATE_TEXT;
                    scr39_SplitString(scrString("move_unlock_bathroom"));
                    o39_aDoorBath2.open = ITEM_OPEN;
                }
                else
                {
                    scr39_GotoRoom(ROOM_HALLWAY_UPPER, GOTO_ROOM_STYLE_WALK);
                }
            }
            else if (o39__Game.currRoom == ROOM_LOUNGE)
            {
                scr39_GotoRoom(ROOM_FOYER, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_BEDROOM_UPPER)
            {
                scr39_GotoRoom(ROOM_LOUNGE, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_BALCONY)
            {
                scr39_GotoRoom(ROOM_BEDROOM_UPPER, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_STUDY)
            {
                scr39_GotoRoom(ROOM_BEDROOM_UPPER, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_STUDY_COMPUTER)
            {
                scrSfx(o39__Game.soundComputerOff, 50);
                scr39_GotoRoom(ROOM_STUDY, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_ATTIC)
            {
                scr39_GotoRoom(ROOM_HALLWAY_UPPER, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_BASEMENT)
            {
                scr39_GotoRoom(ROOM_BACKYARD, GOTO_ROOM_STYLE_WALK);
            }
            else if (o39__Game.currRoom == ROOM_FINAL)
            {
                scr39_GotoRoom(ROOM_BASEMENT, GOTO_ROOM_STYLE_WALK);
            }
        }
        else if (arg0 == 1)
        {
            scr39_CursorUse();
        }
    }
    else if (o39__Game.currRoom == ROOM_KITCHEN && o39__Game.killerMeet == 0)
    {
        o39__Game.state = STATE_TEXT;
        scr39_SplitString(strKillerKitchen);
    }
    else if (o39__Game.currRoom == ROOM_STARTING)
    {
        if (scrPointInBox(x, y, 267, 25, 291, 93))
        {
            scrSfx(o39__Game.soundLocked, 50);
            o39__Game.state = STATE_TEXT;
            scr39_SplitString(scrString("move_boards"));
        }
        else if (scrPointInBox(x, y, 208, 10, 251, 28))
        {
            o39__Game.state = STATE_TEXT;
            scr39_SplitString(scrString("move_trapdoor_up"));
        }
        else if (arg0 == 1)
        {
            scr39_CursorUse();
        }
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY)
    {
        if (scrPointInBox(x, y, 456, 24, 480, 136))
        {
            scr39_GotoRoom(ROOM_LIVING_ROOM, GOTO_ROOM_STYLE_WALK);
        }
        else if (scrPointInBox(x, y, 640, 32, 660, 136))
        {
            scr39_GotoRoom(ROOM_BATHROOM, GOTO_ROOM_STYLE_WALK);
        }
        else if (scrPointInBox(x, y, 602, 56, 624, 128))
        {
            scr39_GotoRoom(7, GOTO_ROOM_STYLE_WALK);
        }
        else if (scrPointInBox(x, y, 536, 68, 592, 120))
        {
            if (o39_aGate.open == ITEM_OPEN)
            {
                scr39_GotoRoom(ROOM_HALLWAY_UPPER, GOTO_ROOM_STYLE_WALK);
            }
            else
            {
                scrSfx(o39__Game.soundLocked, 50);
                o39__Game.state = STATE_TEXT;
                scr39_SplitString(scrString("move_stair_gate"));
            }
        }
        else if (arg0 == 1)
        {
            scr39_CursorUse();
        }
    }
    else if (o39__Game.currRoom == ROOM_LIVING_ROOM)
    {
        if (scrPointInBox(x, y, 824, 32, 856, 136))
        {
            if (o39_aDoorVines.open == ITEM_OPEN)
            {
                scr39_GotoRoom(ROOM_SUN_ROOM, GOTO_ROOM_STYLE_WALK);
            }
            else
            {
                scrSfx(o39__Game.soundLocked, 50);
                o39__Game.state = STATE_TEXT;
                scr39_SplitString(scrString("move_thick_vines"));
            }
        }
        else if (scrPointInBox(x, y, 1048, 40, 1064, 120))
        {
            scr39_GotoRoom(ROOM_FOYER, GOTO_ROOM_STYLE_WALK);
        }
        else if (arg0 == 1)
        {
            scr39_CursorUse();
        }
    }
    else if (o39__Game.currRoom == ROOM_FOYER)
    {
        if (scrPointInBox(x, y, 48, 304, 80, 376))
            scr39_GotoRoom(ROOM_DINING_ROOM, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 296, 304, 336, 376))
            scr39_GotoRoom(ROOM_LIVING_ROOM, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 96, 240, 112, 288))
            scr39_GotoRoom(ROOM_CHILDRENS, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 176, 264, 200, 288))
            scr39_GotoRoom(ROOM_HALLWAY_UPPER, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 304, 232, 336, 272))
            scr39_GotoRoom(ROOM_LOUNGE, GOTO_ROOM_STYLE_WALK);
        else if (arg0 == 1)
            scr39_CursorUse();
    }
    else if (o39__Game.currRoom == ROOM_SUN_ROOM && scrPointInBox(x, y, 792, 248, 840, 376))
    {
        scr39_GotoRoom(ROOM_GARDEN, GOTO_ROOM_STYLE_WALK);
    }
    else if (o39__Game.currRoom == ROOM_DINING_ROOM && scrPointInBox(x, y, 1488, 264, 1512, 352))
    {
        scr39_GotoRoom(ROOM_KITCHEN, GOTO_ROOM_STYLE_WALK);
    }
    else if (o39__Game.currRoom == ROOM_KITCHEN)
    {
        if (scrPointInBox(x, y, 1620, 264, 1640, 336))
            scr39_GotoRoom(ROOM_GARAGE, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 1772, 272, 1800, 328))
            scr39_GotoRoom(ROOM_POOL, GOTO_ROOM_STYLE_WALK);
        else if (arg0 == 1)
            scr39_CursorUse();
    }
    else if (o39__Game.currRoom == ROOM_GARAGE && scrPointInBox(x, y, 1942, 254, 2018, 342))
    {
        if (o39_aDoorGarage.open == ITEM_OPEN)
        {
            scr39_GotoRoom(ROOM_FRONT_ENTRANCE, GOTO_ROOM_STYLE_WALK);
        }
        else
        {
            scrSfx(o39__Game.soundLocked, 50);
            o39__Game.state = STATE_TEXT;
            scr39_SplitString(scrString("move_garage_closed"));
        }
    }
    else if (o39__Game.currRoom == ROOM_POOL && scrPointInBox(x, y, 320, 462, 378, 608))
    {
        scr39_GotoRoom(ROOM_MAZE_ENTRANCE, GOTO_ROOM_STYLE_WALK);
    }
    else if (o39__Game.currRoom == ROOM_MAZE_ENTRANCE)
    {
        if (scrPointInBox(x, y, 390, 462, 416, 608))
            scr39_GotoRoom(ROOM_POOL, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 720, 462, 762, 608))
            scr39_GotoRoom(ROOM_BACKYARD, GOTO_ROOM_STYLE_WALK);
        else if (arg0 == 1)
            scr39_CursorUse();
    }
    else if (o39__Game.currRoom == ROOM_MAZE)
    {
        if (scrPointInBox(x, y, 944, 496, 976, 560))
        {
            scr39_GotoRoom(ROOM_MAZE, GOTO_ROOM_STYLE_WALK);
            o39__Game.lastRoom = ROOM_MAZE;
        }
        else if (scrPointInBox(x, y, 872, 480, 888, 592))
        {
            scr39_GotoRoom(ROOM_MAZE, GOTO_ROOM_STYLE_WALK);
            o39__Game.lastRoom = ROOM_MAZE;
        }
        else if (scrPointInBox(x, y, 1024, 480, 1048, 592))
        {
            scr39_GotoRoom(ROOM_MAZE, GOTO_ROOM_STYLE_WALK);
            o39__Game.lastRoom = ROOM_MAZE;
        }
        else if (arg0 == 1)
        {
            scr39_CursorUse();
        }
    }
    else if (o39__Game.currRoom == ROOM_BACKYARD && scrPointInBox(x, y, 1644, 512, 1696, 560))
    {
        scr39_GotoRoom(ROOM_MAZE_ENTRANCE, GOTO_ROOM_STYLE_WALK);
    }
    else if (o39__Game.currRoom == ROOM_GARDEN)
    {
        if (scrPointInBox(x, y, 557, 744, 621, 782))
            scr39_GotoRoom(ROOM_BACKYARD, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 532, 752, 552, 796))
            scr39_GotoRoom(ROOM_SUN_ROOM, GOTO_ROOM_STYLE_WALK);
        else if (arg0 == 1)
            scr39_CursorUse();
    }
    else if (o39__Game.currRoom == ROOM_FRONT_ENTRANCE && scrPointInBox(x, y, 1488, 752, 1520, 800))
    {
        scr39_GotoRoom(ROOM_GARDEN, GOTO_ROOM_STYLE_WALK);
    }
    else if (o39__Game.currRoom == ROOM_CHILDRENS && scrPointInBox(x, y, 1816, 720, 1832, 792))
    {
        scr39_GotoRoom(ROOM_HALLWAY_UPPER, GOTO_ROOM_STYLE_WALK);
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY_UPPER)
    {
        if (scrPointInBox(x, y, 2020, 704, 2048, 824))
            scr39_GotoRoom(ROOM_FOYER, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 2072, 716, 2088, 764))
            scr39_GotoRoom(ROOM_CHILDRENS, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 2200, 704, 2226, 832))
            scr39_GotoRoom(25, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 2152, 720, 2168, 792))
            scr39_GotoRoom(24, GOTO_ROOM_STYLE_WALK);
        else if (scrPointInBox(x, y, 2128, 728, 2140, 760))
            scr39_GotoRoom(31, GOTO_ROOM_STYLE_WALK);
        else if (arg0 == 1)
            scr39_CursorUse();
    }
    else if (o39__Game.currRoom == ROOM_PLAYROOM && scrPointInBox(x, y, 48, 936, 72, 1016))
    {
        scr39_GotoRoom(ROOM_HALLWAY_UPPER, GOTO_ROOM_STYLE_WALK);
    }
    else if (o39__Game.currRoom == ROOM_BATHROOM_UPPER && scrPointInBox(x, y, 589, 931, 607, 989))
    {
        scr39_GotoRoom(ROOM_STUDY, GOTO_ROOM_STYLE_WALK);
    }
    else if (o39__Game.currRoom == 27)
    {
        if (scrPointInBox(x, y, 1232, 936, 1256, 1016))
        {
            if (instance_exists(o39_aChairBlock))
            {
                scrSfx(o39__Game.soundLocked, 50);
                o39__Game.state = STATE_TEXT;
                scr39_SplitString(scrString("move_blocked_chair"));
            }
            else
            {
                scr39_GotoRoom(ROOM_HALLWAY_UPPER, GOTO_ROOM_STYLE_WALK);
            }
        }
        else if (scrPointInBox(x, y, 1292, 936, 1320, 1008))
        {
            scr39_GotoRoom(ROOM_STUDY, GOTO_ROOM_STYLE_WALK);
        }
        else if (scrPointInBox(x, y, 1436, 944, 1456, 976))
        {
            scr39_GotoRoom(ROOM_BALCONY, GOTO_ROOM_STYLE_WALK);
        }
        else if (arg0 == 1)
        {
            scr39_CursorUse();
        }
    }
    else if (arg0 == 1)
    {
        scr39_CursorUse();
    }
    else
    {
        o39__Game.state = STATE_TEXT;
        scr39_SplitString(scrString("move_cant_go"));
    }
    
    with (o39__Game)
    {
        if (nextRoom != currRoom)
        {
            if (bgmState == 1)
            {
                if (bgmCurr != bgmScene[nextRoom])
                    muteBGM();
            }
            
            lastRoom = currRoom;
        }
    }
}
