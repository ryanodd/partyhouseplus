if (photoed)
{
    if (tPhoto < 120)
    {
        tPhoto++;
    }
    else
    {
        tPhoto = 0;
        photoed = false;
    }
    
    exit;
}

if (state == 0)
{
    if (t < 30)
    {
        t++;
    }
    else
    {
        t = 0;
        state++;
    }
}
else if (state == 1)
{
    if (!place_meeting(x, y + dir, oBlockPar))
    {
        var player = instance_place(x, y + dir, oPlayer);
        
        if (instance_exists(player))
        {
            player.y += dir;
            player.yy += dir;
        }
        
        var enemy = instance_place(x, y + dir, o46_eDisca);
        
        if (instance_exists(enemy))
            enemy.y += dir;
        
        var balloon = instance_place(x, y + dir, o46_Balloon);
        
        if (instance_exists(balloon))
            balloon.y += dir;
        
        enemy = collision_rectangle(x - 1, y, x + sprite_get_width(sprite_index) + 1, y + 31, o46_eWallBomb, 0, 1);
        
        if (instance_exists(enemy))
            enemy.y += dir;
        
        enemy = collision_rectangle(x - 1, y, x + sprite_get_width(sprite_index) + 1, y + 31, o46_eDolphin, 0, 1);
        
        if (instance_exists(enemy))
            enemy.y += dir;
        
        y += dir;
    }
    else
    {
        dir = -dir;
        state = 0;
    }
}
