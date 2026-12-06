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
        wall[0] = instance_create(x, y, oBlockSq);
        wall[1] = instance_create(x + 16, y, oBlockSq);
        wall[2] = instance_create(x, y + 16, oBlockSq);
        wall[3] = instance_create(x + 16, y + 16, oBlockSq);
        
        for (var i = 0; i < 4; i++)
            wall[i].visible = 0;
        
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ >= tSolid)
    {
        t = 0;
        image_index = 0;
        
        for (var i = 0; i < 4; i++)
        {
            with (wall[i])
                instance_destroy();
        }
        
        state = 0;
    }
}
