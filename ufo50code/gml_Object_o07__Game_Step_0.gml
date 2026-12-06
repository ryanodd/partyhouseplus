if (state == UnknownEnum.Value_4)
    exit;

if (current_second != previous_second && introPlaying == 0)
{
    global.g07_totalTime++;
    previous_second = current_second;
}

enemyWallCheckCount++;

if (tBgm != -1)
{
    if (tBgm-- == 0)
    {
        scr07_BGM(0);
        tBgm = -1;
    }
}

if (saveDelay > 0)
    saveDelay -= 1;

with (o07_DoorIn)
{
    if (areaTo == 0 && alarm[0] == -1)
        alarm[0] = 2;
}

if (loadRoom)
{
    with (o07_Player)
    {
        x = other.loadPlayerX;
        y = other.loadPlayerY;
        flip = other.loadPlayerFlip;
        image_index = 0;
        sprTorso = s07_pTorso;
        
        if (o07__Game.modSlot[UnknownEnum.Value_0] == 2)
            sprTorso = s07_pTorsoB;
        
        if (o07__Game.modSlot[UnknownEnum.Value_3] == 2)
            sprTorso = s07_pTorsoC;
        
        if (o07__Game.modSlot[UnknownEnum.Value_1] == 2)
            instance_create(x, y - 48, o07_pDrone);
    }
    
    loadRoom = false;
}

if (bossActive)
{
    with (o07_zDoor)
    {
        if (sprite_index != s07_DoorClose)
        {
            sprite_index = s07_DoorClose_Lock;
            image_index = 0;
            state = 0;
            
            if (!instance_place(x, y, o07_zDoorBlock))
            {
                with (instance_create(x, y, o07_zDoorBlock))
                    visible = false;
            }
            
            if (!instance_place(x + 32, y, o07_zDoorBlock))
            {
                with (instance_create(x + 32, y, o07_zDoorBlock))
                    visible = false;
            }
        }
    }
}
else
{
    bossHPDraw = 0;
    
    with (o07_zDoor)
    {
        if (sprite_index == s07_DoorClose_Lock)
            sprite_index = s07_Door;
    }
}

switch (state)
{
    case 0:
        hpDraw = approach(hpDraw, hp, lerp(1, 5, abs(hpDraw - hp) > 20));
        
        if (!bossActive)
            bossHP = 0;
        
        bossHPDraw = approach(bossHPDraw, bossHP, 5);
        areaVisited[currArea] = true;
        break;
    
    case 1:
        hpDraw = hp;
        bossHP = 0;
        bossHPDraw = 0;
        break;
    
    case 2:
        scr07_MenuEquipMode();
        break;
    
    case 3:
        scr07_MenuMapMode();
        break;
    
    case 1000:
        scr07_GameEnd();
        break;
}

if (heatArea)
    heatAlpha = min(heatAlpha + 0.12, 1);
else
    heatAlpha = max(heatAlpha - 0.12, 0);

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_3 = 3,
    Value_4
}
