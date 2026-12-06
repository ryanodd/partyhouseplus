target = instance_nearest(x, y, o12_Player);

if (moveTimer > 0)
{
    if (sprite_index == s12_mapEnemySmoke)
        sprite_index = s12_mapEnemy;
    
    moveTimer -= 1;
    x += deltaX;
    y += deltaY;
    
    if (moveTimer == 0)
        life -= 1;
}
else
{
    if (height == -1)
    {
        if (instance_place(x, y, o12_mapLow))
            height = 0;
        else if (instance_place(x, y, o12_mapHigh))
            height = 1;
    }
    
    if (distance_to_point(target.x, target.y) > 128 && life < 6)
        instance_destroy();
}

if (moveTimer == 0 && target.moveTimer == 0)
{
    obj = instance_place(x, y, o12_Player);
    
    if (!instance_exists(obj))
    {
        if (!instance_exists(o12_Player))
            instance_destroy();
        
        var playerNearest = instance_nearest(x, y, o12_Player);
        
        if (life < 1 && point_distance(x, y, playerNearest.x, playerNearest.y) > 32)
            instance_destroy();
    }
    else if (obj.moveTimer == 0 && o12__Game.state == 0)
    {
        if (instance_place(o12__Game.party[0].x, o12__Game.party[0].y, o12__Warp))
        {
            instance_destroy();
        }
        else
        {
            with (o12_Player)
            {
                if (type > 8)
                    type = origType;
            }
            
            obj = instance_place(o12__Game.party[0].x, o12__Game.party[0].y, o12_mapTrap);
            
            with (obj)
                instance_destroy();
            
            scr12_StartBattle();
            kill = true;
        }
    }
}
