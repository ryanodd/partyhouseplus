if (shootType == SHOOT_PLAYER)
{
    var player = instance_nearest(x, y, o08_mgPlayer);
    
    if (!verify(player))
        exit;
    
    obj = instance_create((x + floor(sprite_width / 2)) - 2, (y + floor(sprite_height / 2)) - 2, o08_mgEnemy);
    obj.image_index = 6;
    obj.moveType = MOVE_BULLET;
    obj.invincible = true;
    obj.depth = depth - 1;
    obj.direction = point_direction(obj.x, obj.y, player.x, player.y);
    
    with (obj)
    {
        speedMax = 0.5;
        speed = speedMax;
    }
}
else if (shootType == SHOOT_SPREAD)
{
    for (var i = 0; i < 3; i++)
    {
        obj = instance_create(x - 4, y + 2, o08_mgEnemy);
        obj.image_index = 6;
        obj.moveType = MOVE_BULLET;
        obj.invincible = true;
        obj.depth = depth - 1;
        obj.direction = 210 - (30 * i);
        
        with (obj)
        {
            speedMax = 0.5;
            speed = speedMax;
        }
    }
}
else
{
    obj = instance_create(x, (y + sprite_height) - 4, o08_mgEnemy);
    obj.image_index = 6;
    obj.moveType = MOVE_BULLET;
    obj.invincible = true;
    obj.depth = depth - 1;
    
    if (shootDir == 270)
    {
        obj.direction = 270;
        obj.y += 4;
    }
    else if (shootDir == 180)
    {
        obj.image_index = 15;
        obj.direction = 180;
        obj.x -= 4;
    }
    else if (shootDir == 0)
    {
        obj.image_index = 15;
        obj.direction = 0;
        obj.x += 4;
    }
    else
    {
        obj.direction = 90;
        obj.y -= 4;
    }
    
    with (obj)
    {
        speedMax = 0.5;
        speed = speedMax;
    }
}
