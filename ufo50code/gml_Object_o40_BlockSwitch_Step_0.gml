if (state == 0)
{
    if (instance_position(x + 4, y - 1, oPlayer))
    {
        scrSfx(sfx_switch00, 70);
        image_index = 1;
        
        if (instance_exists(blockSafe))
        {
            with (blockSafe)
                instance_destroy();
        }
        
        if (instance_exists(blockLoose))
            blockLoose.state = 1;
        
        state = 1;
    }
}
