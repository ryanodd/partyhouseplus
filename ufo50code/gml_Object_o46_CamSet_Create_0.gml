yy = y;

while (!place_meeting(x, yy, oBlockPar))
{
    yy += 16;
    
    if (yy > room_height)
        break;
}
