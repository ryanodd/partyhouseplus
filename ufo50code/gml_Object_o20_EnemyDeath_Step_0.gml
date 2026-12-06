if (fellInHole)
{
    if (timer == 0)
    {
        spriteColor = global.palette[0];
        image_angle = 0;
        image_xscale = 0.5;
        image_yscale = 0.5;
        holeShiftX = 8;
        holeShiftY = 16;
        
        with (o20_Game)
            scrSfx(soundFellInHole, 60);
    }
    
    if (timer == 5)
    {
        spriteColor = global.palette[9];
        image_angle = 90;
        holeShiftY += 16;
    }
    
    if (timer == 10)
    {
        spriteColor = global.palette[17];
        image_angle = 180;
        holeShiftX += 16;
        
        if (instance_number(o20_EnemyDeath) <= 1)
            scrFFrame(12);
    }
    
    if (timer == 15)
    {
        spriteColor = global.palette[25];
        image_angle = 270;
        holeShiftY -= 16;
    }
    
    if (timer == 20)
    {
        spriteColor = global.palette[30];
        image_angle = 0;
        holeShiftX -= 16;
    }
    
    if (timer == 25)
        spriteColor = global.palette[29];
    
    if (timer == 30)
        instance_destroy();
    
    if (timer == 40)
    {
    }
}
else if (squish)
{
    if (timer == 0)
    {
        spriteColor = global.palette[0];
        image_yscale = 0.5;
        squishShift = 18;
        
        with (o20_Game)
            scrSfx(soundSquished, 60);
    }
    
    if (timer == 5)
        spriteColor = global.palette[9];
    
    if (timer == 10)
    {
        spriteColor = global.palette[17];
        
        if (instance_number(o20_EnemyDeath) <= 1)
            scrFFrame(12);
    }
    
    if (timer == 15)
        spriteColor = global.palette[25];
    
    if (timer == 20)
    {
        spriteColor = global.palette[30];
        image_yscale = 0.3;
        squishShift = 24;
    }
    
    if (timer == 25)
        spriteColor = global.palette[29];
    
    if (timer == 30)
        instance_destroy();
}
else
{
    if (timer == 0)
        spriteColor = global.palette[0];
    
    if (timer == 5)
        spriteColor = global.palette[9];
    
    if (timer == 10)
    {
        spriteColor = global.palette[17];
        
        if (instance_number(o20_EnemyDeath) <= 1)
            scrFFrame(12);
    }
    
    if (timer == 15)
        spriteColor = global.palette[25];
    
    if (timer == 20)
        spriteColor = global.palette[30];
    
    if (timer == 25)
        spriteColor = global.palette[29];
    
    if (timer == 30)
        instance_destroy();
}

timer++;
