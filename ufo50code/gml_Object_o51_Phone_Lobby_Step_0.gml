if (triggered)
{
    image_index = 1;
    
    if (!instance_exists(oTextBox))
    {
        image_index = 0;
        triggered = false;
        
        with (o51_Game)
            waiting = false;
    }
}
