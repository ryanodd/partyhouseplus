if (state == 1)
{
    if (ySpeed < 5)
        ySpeed += 0.2;
    
    ground = instance_place(x, y + ySpeed, oBlockPar);
    
    if (!ground)
    {
        y += ySpeed;
    }
    else
    {
        scrSfx(sfx_thud00, 72);
        
        for (var i = 0; i < 3; i++)
        {
            instance_create(x + (16 * i), ground.y - 16, oBlockSq);
            tile_add(bg40_Traps, 0, 0, 16, 16, x + (16 * i), ground.y - 16, 99);
        }
        
        depth = 90;
        instance_destroy();
    }
}
