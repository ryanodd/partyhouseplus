vspeed += 0.6;

if (y > (room_height * 0.5) && !bounced)
{
    vspeed = -2;
    o35_Background.y += 16;
    
    with (o35_Game)
    {
        hp = max(hp - 25, 0);
        
        if (gameState != UnknownEnum.Value_1)
            gameState = UnknownEnum.Value_0;
    }
    
    with (o35__Enemy)
        hp = max(hp - 25, 0);
    
    bounced = true;
}

if (y > (room_height + 96))
    instance_destroy();

enum UnknownEnum
{
    Value_0,
    Value_1
}
