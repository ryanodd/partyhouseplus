if (!init)
{
    door = instance_create(xDoor, yDoor, o16_SwitchDoor);
    door.dad = id;
    init = true;
}

if (state == STATE_OPEN)
{
    t++;
    
    if (t == 5)
        image_index = 1;
    
    if (t >= 240)
    {
        if ((t % 10) == 0)
            image_index = ++image_index % 2;
    }
    
    if (t >= 300)
    {
        t = 0;
        image_index = 0;
        door = instance_create(xDoor, yDoor, o16_SwitchDoor);
        door.dad = id;
        door.image_index = 3;
        door.state = 10;
        state = STATE_CLOSING;
    }
}
