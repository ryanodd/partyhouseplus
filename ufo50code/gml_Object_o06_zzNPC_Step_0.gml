if (!global.textboxExists)
{
    if (sprite_index != s06_NPCBall)
    {
        sprite_index = s06_NPCBall;
        image_speed = 0;
        
        if (canBeRescued)
            image_index = 1;
        else
            image_index = 0;
    }
    
    if (isRescued)
    {
        repeat (10)
        {
            var _fx = instance_create(x + scrIRandomRange(-8, 8), y + scrIRandomRange(-8, 8), oFX_StarRotate);
            _fx.direction = 90;
            _fx.speed = rand(1, 3);
            _fx.depth = depth;
        }
        
        instance_destroy();
    }
}

with (o06_zPlayer)
{
    if (y < other.y)
        other.depth = o06_PlayerBall.depth - 1;
    else
        other.depth = o06_PlayerBall.depth + 1;
}

collideCount = max(collideCount - 1, 0);
