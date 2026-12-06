function scr13_CameraYLimit(arg0)
{
    var yCoord = arg0;
    
    if (yCoord < 100)
        yCoord = 100;
    
    if (yCoord > (room_height - 124) && state != STATE_ENDING)
        yCoord = room_height - 124;
    
    return yCoord;
}
