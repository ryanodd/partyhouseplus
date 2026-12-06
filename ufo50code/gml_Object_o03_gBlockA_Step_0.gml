if (state == 0)
{
    if (place_meeting(x, y, oPlayer))
    {
        flash = 4;
        state = 1;
    }
}
else if (state == 1)
{
    if (flash < 4)
    {
        flash++;
        image_index = 0;
    }
    else
    {
        flash = 0;
        image_index = 1;
    }
    
    if (t++ >= tWarning)
    {
        with (o03_Mas)
            scrSfx(soundGBlock, 10);
        
        t = 0;
        image_index = 1;
        wall = instance_create(x, y, oBlockSq);
        wall.visible = 0;
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ >= tSolid)
    {
        t = 0;
        image_index = 0;
        
        with (wall)
            instance_destroy();
        
        state = 0;
    }
}
