if (sprite_index == s07_SaveShellClose)
{
    scr07_BGM(3);
    
    with (o07_Player)
        sprite_index = s07_pFace;
    
    sprite_index = s07_SaveShellClosed;
    var _newMod = false;
    
    for (var i = 0; i < 4; i++)
    {
        if (o07__Game.modSlot[i] == 99)
        {
            _newMod = true;
            break;
        }
    }
    
    if (_newMod)
        o07__Game.state = UnknownEnum.Value_2;
    else
        o07__Game.state = o07__Game.menuState;
    
    if (o07__Game.state == UnknownEnum.Value_2)
        o07__Game.menuFrame = 0;
    else
        o07__Game.menuFrame = 4;
    
    with (o07_EnemyRespawner)
    {
        if (!instance_exists(owner))
            respawnCount = 0;
        
        if (respawnCount <= 0)
            event_user(0);
    }
    
    scr07_RoomCleanupOnExit();
    
    for (var i = 0; i < 4; i++)
    {
        if (o07__Game.modSlot[i] == 1)
        {
            o07__Game.sel = i;
            break;
        }
    }
}
else if (sprite_index == s07_SaveShellOpen)
{
    scr07_BGM(0);
    sprite_index = s07_SaveShell;
    depth = 105;
    
    with (o07_Player)
    {
        sprite_index = s07_pStand;
        o07__Game.hp = o07__Game.hpMax;
        sprTorso = s07_pTorso;
        
        if (o07__Game.modSlot[UnknownEnum.Value_0] == 2)
            sprTorso = s07_pTorsoB;
        
        if (o07__Game.modSlot[UnknownEnum.Value_3] == 2)
            sprTorso = s07_pTorsoC;
        
        if (o07__Game.modSlot[UnknownEnum.Value_1] == 2)
            instance_create(x, y - 48, o07_pDrone);
        
        hspd = 0;
        vspd = 0;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
