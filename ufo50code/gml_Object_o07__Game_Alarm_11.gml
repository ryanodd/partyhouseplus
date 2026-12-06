if (cloneCount > 0 && state != 100)
{
    scrSfx(soundPlayerRespawn, 80);
    cloneCount--;
    tileFlicker = 50;
    alarm[2] = 1;
    
    with (o07_ScreenFade)
        instance_destroy();
    
    if ((instance_exists(o07_eBossX_Phase1) && o07_eBossX_Phase1.state >= 1) || (instance_exists(o07_eBossX_Phase2) && o07_eBossX_Phase2.state >= 2))
        scr07_BossXRoom().reposition_room(3072).center_respawn();
    
    with (o07_Player)
    {
        with (o07_pDrone)
            instance_destroy();
        
        with (o07_pShadow)
            instance_destroy();
        
        x = respawnPosX;
        y = respawnPosY;
        var _flip = respawnPosFlip;
        event_perform(ev_create, 0);
        flip = _flip;
        respawnPosX = x;
        respawnPosY = y;
        respawnPosFlip = flip;
        respawnCount = respawnCountMax;
        sprite_index = s07_pRespawn;
        image_index = 0;
        image_speed = 0;
        o07__Game.hp = o07__Game.hpMax;
        sprTorso = s07_pTorso;
        
        if (o07__Game.modSlot[UnknownEnum.Value_0] == 2)
            sprTorso = s07_pTorsoB;
        
        if (o07__Game.modSlot[UnknownEnum.Value_3] == 2)
            sprTorso = s07_pTorsoC;
        
        if (o07__Game.modSlot[UnknownEnum.Value_1] == 2)
            instance_create(x, y - 48, o07_pDrone);
        
        if (instance_place(x, y, o07_SaveStation))
        {
            flip = false;
            set_yview(y - 96);
        }
    }
    
    with (o07__EnemyShot)
        instance_destroy();
    
    with (o07_EnemyRespawner)
    {
        if (!instance_exists(owner))
            respawnCount--;
        
        if (respawnCount <= 0)
            event_user(0);
    }
    
    with (o07__Enemy)
    {
        if (object_index != o07_eBossX_Phase3_Head && object_index != o07_eBossX_Phase3_Ball)
        {
            x = xstart;
            y = ystart;
        }
        
        if (object_index == o07_eBossBig)
        {
            speed = 0;
            direction = 270;
        }
        
        if (object_index == o07_eFlipper || object_index == o07_eFlipperShoot)
        {
            flip = flipStart;
            image_yscale = yScaleStart;
        }
        
        if (string_pos("o07_eBoss", object_get_name(object_index)) != 1)
            hp = maxHP;
        else
            hp = min(hp + (ceil((maxHP * 0.25) / 5) * 5), maxHP);
    }
    
    with (o07__EnemyMoveable)
    {
        if (object_index != o07_eBossX_Phase3)
        {
            x = xstart;
            y = ystart;
        }
        
        if (string_pos("o07_eBoss", object_get_name(object_index)) != 1)
            hp = maxHP;
        else
            hp = min(hp + (ceil((maxHP * 0.25) / 5) * 5), maxHP);
    }
    
    with (o07__iShield)
    {
        if (hasBeenCollected == 1)
        {
            hasBeenCollected = 0;
            
            for (var _i = 0; _i < ds_list_size(o07__Game.upgradeCollected); _i++)
            {
                var _poscheck = ds_list_find_value(o07__Game.upgradeCollected, _i);
                
                if (_poscheck[0] == other.x && _poscheck[1] == other.y)
                {
                    ds_list_delete(o07__Game.upgradeCollected, _i);
                    break;
                }
            }
            
            o07__Game.shields -= 1;
            o07__Game.hp -= 5;
            o07__Game.hpMax -= 5;
            
            if (!instance_place(x, y, o07__eAcid))
                visible = true;
        }
    }
    
    set_xview((o07_Player.x div screenWidth) * screenWidth);
    
    if (room == rm07_GravGuns)
        set_yview((o07_Player.y div screenHeight) * screenHeight);
    else
        set_yview((o07_Player.y div screenHeightEx) * screenHeightEx);
    
    state = 0;
    hp = hpMax;
}
else
{
    scrExitToTitleScreen();
    instance_destroy();
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_3 = 3
}
