numLives -= 1;

if (numLives < 0)
{
    if (state != 3)
    {
        scrSaveGame(0);
        state = -1;
    }
}
else
{
    if (numPlayers == 2)
        currPlayer += 1;
    
    if (currPlayer > 1)
        currPlayer = 0;
    
    state = 0;
    arrowBlink = 0;
    set_view(viewOrigX, viewOrigY);
    var obj = instance_create(144, 984, o01__Player);
    obj.type = playerType;
    
    switch (playerType)
    {
        case 0:
            o01__Player.sprite_index = s01_WarriorStand;
            break;
        
        case 1:
            o01__Player.sprite_index = s01_ArcherStand;
            break;
        
        case 2:
            o01__Player.sprite_index = s01_ScoutStand;
            break;
        
        case 3:
            o01__Player.sprite_index = s01_EngineerStand;
            break;
        
        case 4:
            o01__Player.sprite_index = s01_KamikazeStand;
            break;
    }
}
