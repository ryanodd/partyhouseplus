event_inherited();

with (myBody)
{
    sprite_index = s06_RhinoBody;
    image_speed = 0.05;
    
    if (place_meeting(x, y, o06_Bush))
        visible = false;
}

with (myHead)
{
    sprite_index = s06_RhinoHead;
    image_speed = 0;
    
    if (place_meeting(x, y, o06_Bush))
        visible = false;
}

isRamming = false;
returnLerp = 1;
atX = x;
atY = y;
killValue = 4;
