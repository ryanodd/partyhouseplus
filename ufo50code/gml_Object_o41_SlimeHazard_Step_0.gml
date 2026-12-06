if (!instance_place(x, y, o41__Pickup))
{
    event_inherited();
    
    if (!onGround)
        image_index = 1;
    else
        image_index = 0;
}
else
{
    image_index = 0;
}
