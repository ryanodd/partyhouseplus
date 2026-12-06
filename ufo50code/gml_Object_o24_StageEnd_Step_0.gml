if (!verify(o24_Player))
    exit;

if (o24_Player.state >= 8)
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == 0)
{
    if (t++ >= 10)
    {
        with (o24_Mas)
            scrSfx(soundSecretSpawn, 80);
        
        t = 0;
        var xx, yy;
        
        if (num == 0)
        {
            xx = (_xview - 8) + (scrIRandomRange(2, 23) * 16);
            yy = _yview + 8 + (scrChoose(4, 7, 10) * 16);
        }
        else if (num == 1)
        {
            xx = _xview + (scrIRandomRange(2, 23) * 16);
            xx = min(xx, 7968);
            yy = _yview + 168;
        }
        else if (num == 2)
        {
            xx = (_xview - 8) + (scrIRandomRange(2, 23) * 16);
            yy = _yview + 80;
        }
        
        var p = instance_create(xx, yy, o24_Item);
        p.tMax = 300;
        p.state = 20;
        
        if (step < 4)
            p.num = 0;
        else if (step < 8)
            p.num = 1;
        else
            p.num = 3;
        
        if (step++ >= 8)
        {
            step = 0;
            state = 1;
        }
    }
}
else if (state == 1)
{
    if (!collision_rectangle(_xview, _yview, _xview + 384, _yview + 216, o24_Item, 0, 0))
        state = 2;
}
else if (state == 2)
{
    if (t++ >= 60)
    {
        scrBGM(bgm24_stageClear);
        t = 0;
        
        with (o24_Player)
        {
            playerControl = false;
            invincible = true;
            scrInputClear();
        }
        
        state = 3;
    }
}
else if (state == 3)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (num == 0)
        {
            with (o24_Mas)
            {
                camMode = 51;
                xCamPrev = _xview;
                yCamPrev = _yview;
                xCamMin = 4992;
                xCamMax = 6912;
                tCamSnap = 0;
                scr24_SetVisibility(UnknownEnum.Value_2);
            }
            
            with (o24_Player)
                holdRight = true;
        }
        else if (num == 1)
        {
            with (o24_Mas)
            {
                camMode = 52;
                xCamPrev = _xview;
                yCamPrev = _yview;
                xCamMin = 6528;
                xCamMax = _xview;
                tCamSnap = 0;
                scr24_SetVisibility(UnknownEnum.Value_4);
            }
            
            with (o24_Player)
                holdLeft = true;
        }
        else if (num == 2)
        {
            with (o24_Player)
            {
                holdRight = true;
                screenLock = false;
            }
        }
        
        state = 4;
    }
}
else if (state == 4)
{
    if (tTimer++ >= 3)
    {
        tTimer = 0;
        
        if (sTimer == 0)
        {
            if (global.g24_time > 0)
            {
                with (o24_Mas)
                    scrSfx(soundTimeBonus, 80);
                
                global.g24_time -= 5;
                global.g24_time = max(0, global.g24_time);
                global.g24_score += 250;
            }
            else
            {
                sTimer = 1;
            }
        }
        else if (num < 2)
        {
            if (global.g24_time < 150)
                global.g24_time += 5;
        }
    }
    
    if (instance_exists(o24_Player) && (global.g24_time == 150 || num == 2))
    {
        if (num == 0)
        {
            if (o24_Player.x >= 5904)
            {
                muteBGM();
                o24_Player.holdRight = false;
                
                with (o24_Mas)
                {
                    camMode = 51;
                    xCamPrev = _xview;
                    yCamPrev = _yview;
                    xCamMin = 5760;
                    xCamMax = 6528;
                    yCamMin = 2912;
                    yCamMax = 2912;
                    tCamSnap = 0;
                }
                
                state = 5;
            }
        }
        else if (num == 1)
        {
            if (oPlayer.x <= 6848)
            {
                muteBGM();
                o24_Player.holdLeft = false;
                
                with (o24_Mas)
                {
                    camMode = 50;
                    xCamPrev = _xview;
                    yCamPrev = _yview;
                    xCamMin = 6528;
                    xCamMax = 6528;
                    yCamMin = 2464;
                    yCamMax = 2464;
                    tCamSnap = 0;
                }
                
                state = 5;
            }
        }
        else if (num == 2)
        {
            if (t++ >= 360)
            {
                t = 0;
                
                with (o24__enemyPar)
                    instance_destroy();
                
                with (o24__eBulletPar)
                    instance_destroy();
                
                with (o24_Player)
                    instance_destroy();
                
                with (o24_Mas)
                {
                    t = 0;
                    state = 90;
                }
                
                state = 10;
            }
        }
    }
}
else if (state == 5)
{
    if (t++ >= 30)
    {
        if (verify(o24_Player))
        {
            var _nextZone;
            
            if (num == 0)
                _nextZone = UnknownEnum.Value_2;
            else
                _nextZone = UnknownEnum.Value_4;
            
            with (o24_Mas)
            {
                currZone = _nextZone;
                scrBGM(zoneBgm[currZone]);
                timerActive = true;
            }
            
            o24_Player.playerControl = true;
            o24_Player.invincible = false;
            instance_destroy();
        }
    }
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_4 = 4
}
