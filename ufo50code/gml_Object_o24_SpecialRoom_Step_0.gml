if (!verify(o24_Mas))
    exit;

if (state == 0)
{
    if (camera_get_view_x(view_get_camera(0)) == x && camera_get_view_y(view_get_camera(0)) == y)
    {
        with (o24_Mas)
        {
            currZone = UnknownEnum.Value_6;
            scrBGM(zoneBgm[currZone]);
        }
        
        t = 0;
        step = 0;
        
        with (o24__eBulletPar)
        {
            if (deletable)
                instance_destroy();
        }
        
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 60)
    {
        t = 0;
        wall = instance_create(x + 176, y + 32, oBlockSq);
        wall.image_xscale = 2;
        wall.visible = false;
        state = 2;
    }
}
else if (state == 2)
{
    if (t++ >= 30)
    {
        t = 0;
        
        if (sTot[num] != 0)
        {
            for (var i = 0; i < sTot[num]; i++)
            {
                spawned[i] = instance_create(xSpawn[num][i], ySpawn[num][i], eSpawn[num][i]);
                
                with (spawned[i])
                {
                    activeState = STATE_ACTIVE;
                    visible = true;
                }
            }
        }
        
        state = 3;
    }
}
else if (state == 3)
{
    var _done = true;
    
    if (sTot[num] != 0)
    {
        for (var i = 0; i < sTot[num]; i++)
        {
            if (instance_exists(spawned[i]))
                _done = false;
        }
    }
    
    if (collision_rectangle(x, y, x + 384, y + 224, oEnemy, 0, 0))
        _done = false;
    
    if (collision_rectangle(x, y, x + 384, y + 224, o24_eDead, 0, 0))
        _done = false;
    
    if (collision_rectangle(x, y, x + 384, y + 224, o24_Torch, 0, 0))
        _done = false;
    
    if (collision_rectangle(x, y, x + 384, y + 224, o24_Item, 0, 0))
        _done = false;
    
    if (instance_exists(o24_eCloud))
        _done = false;
    
    if (_done)
        state = 4;
}
else if (state == 4)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (verify(oPlayer))
        {
            if (oPlayer.state < 8)
                state = 5;
        }
    }
}
else if (state == 5)
{
    if (t++ >= 60)
    {
        t = 0;
        
        if (verify(oPlayer))
        {
            muteBGM();
            
            with (o24_Mas)
                scrSfx(soundPlayerWarp, 80);
            
            with (o24_Item)
                instance_destroy();
            
            with (oPlayer)
            {
                stateAtt = 0;
                tAtt = -1;
                tFireCharge = 0;
                scrInputClear();
                playerControl = false;
                invincible = true;
            }
            
            state = 6;
        }
    }
}
else if (state == 6)
{
    t++;
    
    if ((t % 2) == 0)
    {
        if (instance_exists(oPlayer))
            oPlayer.visible = !oPlayer.visible;
    }
    
    if (t >= 30)
    {
        t = 0;
        depth = -200;
        state = 7;
    }
}
else if (state == 7)
{
    if (t++ >= 30)
    {
        t = 0;
        depth = 95;
        
        if (instance_exists(o24_Player))
        {
            var _num = num;
            
            with (o24_Mas)
            {
                if (_num == 0)
                    currZone = UnknownEnum.Value_1;
                else if (_num == 1)
                    currZone = UnknownEnum.Value_2;
                else
                    currZone = UnknownEnum.Value_4;
                
                tBgmStart = 30;
            }
            
            switch (num)
            {
                case 0:
                    o24_Mas.camMode = 10;
                    o24_Mas.xCamMin = 3456;
                    o24_Mas.xCamMax = 3840;
                    o24_Mas.yCamMin = 2912;
                    o24_Mas.yCamMax = 3360;
                    o24_Player.x = 3528;
                    o24_Player.y = 3504;
                    o24_Player.face = 1;
                    break;
                
                case 1:
                    o24_Mas.camMode = 10;
                    o24_Mas.xCamMin = 5760;
                    o24_Mas.xCamMax = 6528;
                    o24_Mas.yCamMin = 2912;
                    o24_Mas.yCamMax = 2912;
                    o24_Player.x = 5848;
                    o24_Player.y = 3056;
                    o24_Player.face = 1;
                    break;
                
                case 2:
                    o24_Mas.camMode = 10;
                    o24_Mas.xCamMin = 6528;
                    o24_Mas.xCamMax = 6528;
                    o24_Mas.yCamMin = 1792;
                    o24_Mas.yCamMax = 2464;
                    o24_Player.x = 6840;
                    o24_Player.y = 2608;
                    o24_Player.face = -1;
                    break;
                
                case 3:
                    o24_Mas.camMode = 10;
                    o24_Mas.xCamMin = 8064;
                    o24_Mas.xCamMax = 8832;
                    o24_Mas.yCamMin = 1568;
                    o24_Mas.yCamMax = 1792;
                    o24_Player.x = 8136;
                    o24_Player.y = 1936;
                    o24_Player.face = 1;
                    break;
            }
            
            o24_Player.xx = o24_Player.x;
            o24_Player.yy = o24_Player.y;
            o24_Player.sTop = s24_PlayerTopIdle;
            o24_Player.sBottom = s24_PlayerBottomIdle;
            o24_Player.iTop = 0;
            o24_Player.iBottom = 0;
            o24_Player.state = 0;
            state = 8;
        }
    }
}
else if (state == 8)
{
    t++;
    
    if ((t % 2) == 0)
    {
        if (instance_exists(oPlayer))
            oPlayer.visible = !oPlayer.visible;
    }
    
    if (t >= 30)
    {
        t = 0;
        
        with (wall)
            instance_destroy();
        
        with (o24__eBulletPar)
        {
            if (deletable)
                instance_destroy();
        }
        
        if (instance_exists(oPlayer))
        {
            with (oPlayer)
            {
                playerControl = true;
                invincible = false;
                iframes = 0;
                visible = true;
            }
            
            state = 9;
        }
    }
}
else if (state == 9)
{
    if (t++ >= 60)
    {
        t = 0;
        state = 0;
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_4 = 4,
    Value_6 = 6
}
