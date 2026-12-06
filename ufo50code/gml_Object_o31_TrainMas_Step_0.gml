var xv = camera_get_view_x(view_get_camera(0));
var yv = camera_get_view_y(view_get_camera(0));
xBG -= 0.2;
xBG = scrWrapRange(xBG, -288, 0);
xBG2 -= 6;
xBG2 = scrWrapRange(xBG2, -288, 0);

if (state == 0)
{
    var _start = false;
    
    with (o31_Mas)
    {
        if (state == STATE_GAMEPLAY)
            _start = true;
    }
    
    if (_start)
        state = 10;
}

if (state == 10)
{
    if (t-- == 0)
    {
        step++;
        spawn = true;
    }
}
else if (state == 11)
{
    if (instance_number(oEnemy) == 0)
    {
        sNum = 0;
        scrShuffle(dsSpawn);
        state = 10;
    }
}
else if (state == 12)
{
    if (instance_number(oEnemy) == 0)
    {
        t = 0;
        state++;
    }
}
else if (state == 13)
{
    if (t++ >= 120)
    {
        muteBGM();
        t = 0;
        
        if (ds_exists(dsSpawn, ds_type_list))
        {
            ds_list_destroy(dsSpawn);
            dsSpawn = -1;
        }
        
        with (o31__ePar)
            instance_destroy();
        
        with (o31__eBulletPar)
            instance_destroy();
        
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
        
        state++;
    }
}

if (spawn)
{
    spawn = false;
    var w = 0;
    sNum++;
    var shuf = ds_list_find_value(dsSpawn, sNum);
    
    switch (step)
    {
        case 1:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 1;
            break;
        
        case 2:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 8;
            break;
        
        case 3:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 1;
            break;
        
        case 4:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 8;
            break;
        
        case 5:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 1;
            break;
        
        case 6:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 5;
            state = 11;
            break;
        
        case 7:
            instance_create(xv, yv + 120, o31_eToytrain);
            instance_create(xv + 384, yv + 120, o31_eToytrain);
            w = 5;
            break;
        
        case 8:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 1;
            break;
        
        case 9:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 8;
            break;
        
        case 10:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 1;
            break;
        
        case 11:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 5;
            state = 11;
            break;
        
        case 12:
            instance_create(xv, yv + 120, o31_eToytrain);
            instance_create(xv + 384, yv + 120, o31_eToytrain);
            w = 3;
            state = 11;
            break;
        
        case 13:
            with (o31_Mas)
                scrSfx(soundWargEnter, 50, false, false);
            
            var enm = instance_create(xv - 64, yv - 64, o31_eWarg);
            enm.mode = 0;
            enm = instance_create(xv - 64, yv - 64, o31_eWarg);
            enm.mode = 3;
            w = 7;
            state = 11;
            break;
        
        case 14:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 5;
            break;
        
        case 15:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 4;
            break;
        
        case 16:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 3;
            break;
        
        case 17:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 2;
            break;
        
        case 18:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 2;
            break;
        
        case 19:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 20:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 21:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 5;
            state = 11;
            break;
        
        case 22:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 3;
            break;
        
        case 23:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 2;
            break;
        
        case 24:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 2;
            break;
        
        case 25:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 26:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 27:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 5;
            state = 11;
            break;
        
        case 28:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 1;
            break;
        
        case 29:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 8;
            break;
        
        case 30:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 1;
            break;
        
        case 31:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 8;
            break;
        
        case 32:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 1;
            break;
        
        case 33:
            instance_create(xv + xSpawnA[shuf], ySpawnA[shuf], o31_eWargB);
            w = 5;
            state = 11;
            break;
        
        case 34:
            instance_create(xv, yv + 120, o31_eToytrain);
            instance_create(xv + 384, yv + 120, o31_eToytrain);
            w = 3;
            state = 11;
            break;
        
        case 35:
            with (o31_Mas)
                scrSfx(soundWargEnter, 50, false, false);
            
            var enm = instance_create(xv - 64, yv - 64, o31_eWarg);
            enm.mode = 0;
            enm = instance_create(xv - 64, yv - 64, o31_eWarg);
            enm.mode = 3;
            w = 7;
            state = 11;
            break;
        
        case 36:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 3;
            break;
        
        case 37:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 2;
            break;
        
        case 38:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 39:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 40:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 41:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 42:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 43:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 44:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 45:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 46:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 1;
            break;
        
        case 47:
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            
            while (xPuff == xPuffPrev)
                xPuff = scrIRandomRange(0, 10) * 16;
            
            xPuffPrev = xPuff;
            instance_create(xv + 104 + xPuff, yv, o31_ePuffer);
            w = 8;
            state = 12;
            break;
    }
    
    t = w * 30;
}
