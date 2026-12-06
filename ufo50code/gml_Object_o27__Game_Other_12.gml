if (!global.attractMode && !global.cheatID == 1)
{
    var _createdPotion = false;
    
    for (i = 0; i < 10; i++)
    {
        tx = arenaX + (rand(0, arenaWidth - 2) * 16);
        ty = arenaY + (rand(0, arenaHeight - 2) * 16);
        
        if (!instance_position(tx + 8, ty + 8, o27__Active) && !instance_position(tx + 8, ty + 8, o27_Player))
        {
            obj = instance_create(tx, ty, o27__Potion);
            obj.type = potionType;
            _createdPotion = true;
            break;
        }
    }
    
    if (!_createdPotion)
    {
        for (i = 0; i < (arenaWidth * arenaHeight); i++)
        {
            tx += 16;
            
            if (tx > (arenaX + ((arenaWidth - 2) * 16)))
            {
                tx = arenaX;
                ty += 16;
                
                if (ty > (arenaY + ((arenaHeight - 2) * 16)))
                    ty = arenaY;
            }
            
            if (!instance_position(tx + 8, ty + 8, o27__Active) && !instance_position(tx + 8, ty + 8, o27_Player))
            {
                obj = instance_create(tx, ty, o27__Potion);
                obj.type = potionType;
                _createdPotion = true;
                break;
            }
        }
    }
}
