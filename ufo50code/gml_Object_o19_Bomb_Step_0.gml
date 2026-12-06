if (!active)
    exit;

if (state == 0)
{
    ysp += 0.01;
    y += ysp;
    
    if (place_meeting(x, y, oBlockPar))
    {
        y = ceil(y);
        
        while (place_meeting(x, y, oBlockPar))
            y--;
        
        state++;
    }
}

t++;

if (t == 120)
{
    image_speed = 0.2;
}
else if (t == 180)
{
    if (instance_exists(o19_Mas))
        scrSfx(o19_Mas.soundBombExplode, 70);
    
    scrFX(sFX_ExplosionBig, 0.25, x, y);
    
    repeat (4)
        instance_create(x + scrIRandomRange(-24, 24), y + scrIRandomRange(-16, 0), o19_BubbleFx);
    
    with (o19_Mas)
        screenShake = 16;
    
    var enemy = collision_rectangle(x - 32, y - 32, x + 32, y + 32, o19__enemyPar, 0, 0);
    
    if (enemy)
    {
        if (enemy.object_index != o19_bossMap01 && enemy.object_index != o19_bossMap02)
        {
            with (enemy)
                instance_destroy();
        }
    }
    
    var wall = collision_rectangle(x - 32, y - 32, x + 32, y + 32, o19_Crumbler, 0, 0);
    
    if (wall)
    {
        with (wall)
        {
            global.g19_doorOpen[num] = true;
            instance_destroy();
        }
    }
    
    instance_destroy();
}
