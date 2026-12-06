if (frozen)
    exit;

if (instance_place(x, y, o13_Cow))
{
    depth = 65;
    ignoreWalls = true;
    gravityOn = false;
}

event_inherited();

if (!instance_place(x, y, o13__Pickup) && !instance_place(x, y, o13_Cow))
{
    depth = 40;
    ignoreWalls = false;
    
    if (!onTracks)
        gravityOn = true;
}

if (y >= room_height)
    instance_destroy();

if (x <= -16)
    instance_destroy();
