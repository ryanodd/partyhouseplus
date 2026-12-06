function scr13_CameraXLimit(arg0)
{
    var xCoord = arg0;
    
    if (xCoord < 192)
        xCoord = 192;
    
    if (xCoord > (room_width - 192))
        xCoord = room_width - 192;
    
    return xCoord;
}
