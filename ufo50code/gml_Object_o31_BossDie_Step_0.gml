t++;

if (state == 0)
{
    if ((t % 10) == 0)
    {
        var xf = x + xCenter + scrIRandomRange(-32, 32);
        var yf = y + yCenter + scrIRandomRange(-32, 32);
        var fx = scrFX(s31_FxExplosion1, 1/3, xf, yf);
        fx.depth = depth - 10;
    }
    
    if (dad == o31_eZalCoreEnd)
    {
        if ((t % 60) == 0)
        {
            if (image_index < 2)
                image_index++;
        }
    }
    
    if (t >= 180)
    {
        if (dad == o31_eTank)
        {
            wall = instance_place(1152, 1408, o31_SoftWall);
            
            with (wall)
                instance_destroy();
        }
        
        if (dad == o31_ePlo)
        {
            with (wall)
                instance_destroy();
        }
        
        if (dad == o31_eNecrom)
            scrBGM(bgm31_stage04);
        
        if (type == TYPE_MINIBOSS)
        {
            instance_create(xCard, yCard, o31_CardSpawner);
            instance_destroy();
            exit;
        }
        else if (type == TYPE_STAGE_BOSS)
        {
            with (oPlayer)
            {
                scrInputClear();
                control = false;
            }
            
            with (o31_Mas)
            {
                if (state == STATE_GAMEPLAY)
                    scr31_StateSet(STATE_STAGE_END);
            }
            
            instance_destroy();
            exit;
        }
        else if (type == TYPE_ELFAZAR)
        {
            t = 0;
            
            with (oPlayer)
            {
                scrInputClear();
                control = false;
            }
            
            state = 1;
        }
        else if (type == TYPE_DUD)
        {
            instance_destroy();
            exit;
        }
    }
}
else if (state == 1)
{
    if (t == 90)
        image_index = 1;
    
    if (t >= 180)
    {
        for (var i = 0; i < 8; i++)
        {
            var bdir = 45 * i;
            var _x = x + lengthdir_x(16, bdir);
            var _y = y + lengthdir_y(16, bdir);
            var bat = instance_create(_x, _y, o31_eBat);
            bat.dir = bdir;
            bat.dangerous = false;
            bat.t = 9999;
        }
        
        with (o31_Mas)
        {
            scrSfx(soundElfazarEscape, 70);
            
            if (state == STATE_GAMEPLAY)
                scr31_StateSet(STATE_STAGE_END);
        }
        
        instance_destroy();
        exit;
    }
}
