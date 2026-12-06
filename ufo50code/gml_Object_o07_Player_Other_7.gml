if (sprite_index == s07_pWalkIn && !instance_exists(oTextBox))
{
    sprite_index = s07_pStand;
    
    with (o07_DoorIn)
        sprite_index = s07_DoorIn;
    
    var _warpto = scr07_PlayerTraverseDoor();
    x = _warpto[0];
    y = _warpto[1];
    respawnPosX = x;
    respawnPosY = y;
    respawnPosFlip = flip;
    
    with (o07_EnemyRespawner)
    {
        if (!instance_exists(owner))
            respawnCount--;
        
        if (respawnCount <= 0)
            event_user(0);
    }
    
    with (o07__Enemy)
    {
        if (object_index == o07_eBossBig || object_index == o07_eBossWiz || object_index == o07_eBossHang || object_index == o07_eBossX_Phase3_Head)
            continue;
        
        x = xstart;
        y = ystart;
        hp = maxHP;
    }
    
    with (o07__EnemyMoveable)
    {
        if (object_index == o07_eBossFlip || object_index == o07_eBossX_Phase1 || object_index == o07_eBossX_Phase2 || object_index == o07_eBossX_Phase3)
            continue;
        
        x = xstart;
        y = ystart;
        hp = maxHP;
    }
    
    with (o07_pDrone)
    {
        x = o07_Player.x + (cos(angle) * dist);
        y = o07_Player.y + (sin(angle) * dist);
    }
    
    o07__Game.introPlaying = 2;
    o07__Game.introCount = 100;
}
else if (sprite_index == s07_pTeleEnter)
{
    scr07_BGM(0);
    sprite_index = s07_pStand;
    sprTorso = s07_pTorso;
    
    if (o07__Game.modSlot[UnknownEnum.Value_0] == 2)
        sprTorso = s07_pTorsoB;
    
    if (o07__Game.modSlot[UnknownEnum.Value_3] == 2)
        sprTorso = s07_pTorsoC;
    
    with (o07_ShootButton_Permanent)
    {
        event_perform(ev_alarm, 1);
        alarm[1] = 1;
    }
}
else if (sprite_index == s07_pTeleExit)
{
    with (o07__Game)
    {
        alarm[0] = 5;
        newRoom = true;
    }
    
    switch (o07__Game.currArea)
    {
        case 8:
            with (o07__Game)
            {
                room_goto(rm07_GravGuns2);
                currArea = 65;
            }
            
            break;
        
        case 65:
            with (o07__Game)
            {
                room_goto(rm07_GravGuns);
                currArea = 8;
            }
            
            break;
        
        case 24:
            with (o07__Game)
            {
                room_goto(rm07_GravGuns2);
                currArea = 34;
            }
            
            break;
        
        case 34:
            with (o07__Game)
            {
                room_goto(rm07_GravGuns);
                currArea = 24;
            }
            
            break;
        
        case 21:
            with (o07__Game)
            {
                room_goto(rm07_GravGuns3);
                currArea = 78;
            }
            
            break;
        
        case 78:
            with (o07__Game)
            {
                room_goto(rm07_GravGuns);
                currArea = 21;
            }
            
            break;
        
        case 30:
            with (o07__Game)
            {
                room_goto(rm07_GravGuns4);
                currArea = 113;
            }
            
            break;
        
        case 113:
            with (o07__Game)
            {
                room_goto(rm07_GravGuns);
                currArea = 30;
            }
            
            break;
    }
    
    with (o07__Game)
    {
        tileFlicker = 50;
        alarm[2] = 1;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_3 = 3
}
