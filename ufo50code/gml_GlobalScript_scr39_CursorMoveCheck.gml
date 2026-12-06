function scr39_CursorMoveCheck()
{
    obj = instance_position(x, y, o39__ActiveObject);
    
    if (instance_exists(obj))
    {
        if (obj.isDoor)
        {
            if (obj.open == 1 && obj.active)
                return true;
            else
                return false;
        }
        else if (obj.name == "BACK ARROW")
        {
            return true;
        }
    }
    else if (o39__Game.currRoom == ROOM_STARTING && scrPointInBox(x, y, 208, 10, 251, 28))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY && scrPointInBox(x, y, 456, 24, 480, 136))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY && scrPointInBox(x, y, 640, 32, 660, 136))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY && scrPointInBox(x, y, 504, 56, 520, 128))
    {
        return false;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY && scrPointInBox(x, y, 602, 56, 624, 128))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY && scrPointInBox(x, y, 536, 68, 592, 120))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_LIVING_ROOM && scrPointInBox(x, y, 824, 32, 856, 136))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_LIVING_ROOM && scrPointInBox(x, y, 1048, 40, 1064, 120))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_FOYER && scrPointInBox(x, y, 48, 304, 80, 376))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_FOYER && scrPointInBox(x, y, 176, 312, 204, 340))
    {
        return false;
    }
    else if (o39__Game.currRoom == ROOM_FOYER && scrPointInBox(x, y, 296, 304, 336, 376))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_FOYER && scrPointInBox(x, y, 96, 240, 112, 288))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_FOYER && scrPointInBox(x, y, 176, 264, 200, 288))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_FOYER && scrPointInBox(x, y, 304, 232, 336, 272))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_FOYER && scrPointInBox(x, y, 792, 248, 840, 376))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_DINING_ROOM && scrPointInBox(x, y, 1488, 264, 1512, 352))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_KITCHEN && scrPointInBox(x, y, 1620, 264, 1640, 336))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_KITCHEN && scrPointInBox(x, y, 1772, 272, 1800, 328))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_GARAGE && scrPointInBox(x, y, 1942, 254, 2018, 342))
    {
        if (o39_aDoorGarage.open == 1)
            return true;
    }
    else if (o39__Game.currRoom == ROOM_POOL && scrPointInBox(x, y, 320, 462, 378, 608))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_MAZE_ENTRANCE && scrPointInBox(x, y, 390, 462, 416, 608))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_MAZE_ENTRANCE && scrPointInBox(x, y, 720, 462, 762, 608))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_MAZE && scrPointInBox(x, y, 944, 496, 976, 560))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_MAZE && scrPointInBox(x, y, 872, 480, 888, 592))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_MAZE && scrPointInBox(x, y, 1024, 480, 1048, 592))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_BACKYARD && scrPointInBox(x, y, 1644, 512, 1696, 560))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_GARDEN && scrPointInBox(x, y, 532, 752, 552, 796))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_GARDEN && scrPointInBox(x, y, 557, 744, 621, 782))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_SUN_ROOM && scrPointInBox(x, y, 792, 248, 840, 376))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_FRONT_ENTRANCE && scrPointInBox(x, y, 1488, 752, 1520, 800))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_CHILDRENS && scrPointInBox(x, y, 1816, 720, 1832, 792))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY_UPPER && scrPointInBox(x, y, 2020, 704, 2048, 824))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY_UPPER && scrPointInBox(x, y, 2072, 716, 2088, 764))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY_UPPER && scrPointInBox(x, y, 2200, 704, 2226, 832))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY_UPPER && scrPointInBox(x, y, 2152, 720, 2168, 792))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_HALLWAY_UPPER && scrPointInBox(x, y, 2128, 728, 2140, 760))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_PLAYROOM && scrPointInBox(x, y, 48, 936, 72, 1016))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_BATHROOM_UPPER && scrPointInBox(x, y, 589, 931, 607, 989))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_BEDROOM_UPPER && scrPointInBox(x, y, 1232, 936, 1256, 1016))
    {
        if (!instance_exists(o39_aChairBlock))
            return true;
    }
    else if (o39__Game.currRoom == ROOM_BEDROOM_UPPER && scrPointInBox(x, y, 1292, 936, 1320, 1008))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_BEDROOM_UPPER && scrPointInBox(x, y, 1436, 944, 1456, 976))
    {
        return true;
    }
    else if (o39__Game.currRoom == ROOM_BASEMENT && scrPointInBox(x, y, 48, 936, 72, 1016))
    {
        if (o39_aDoorBase.open == 1)
            return true;
    }
    
    return false;
}
