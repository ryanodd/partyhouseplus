if (screenTrig == 1)
{
    with (instance_create(x, y, spawn))
    {
        if (room == rm03_UFO_w6)
            orbDrop = false;
    }
    
    instance_destroy();
}
