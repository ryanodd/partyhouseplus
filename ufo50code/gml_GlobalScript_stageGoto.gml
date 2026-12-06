function stageGoto()
{
    roomSearch = "rm_" + string(mapX) + "_" + string(mapY);
    xx = room_last + 1;
    roomFound = false;
    
    for (var i = 0; i < xx; i += 1)
    {
        roomQuery = room_get_name(i);
        
        if (roomQuery == roomSearch)
        {
            roomFound = true;
            room_goto(i);
        }
    }
    
    if (roomFound == false)
        show_message("room " + string(roomSearch) + " was not found");
}
