if (!verify(o21_Game))
    exit;

repeat (reps)
{
    if ((bounceX != 0 || bounceY != 0) && point_distance(0, 0, deltaX, deltaY) >= 3.2)
    {
        var squid = collision_rectangle(bbox_left - 2, bbox_top - 2, bbox_right + 2, bbox_bottom + 2, o21_Squid, false, false);
        
        if (verify(squid))
        {
            scrSfx(o21_Game.soundKeyGen, 65);
            scrFX(s21_Pow, 0.5, round((x + squid.x) / 2), round((y + squid.y) / 2));
            scrFFrame(8);
            var newKey = instance_create(squid.x - 16, squid.y, o21_Key);
            
            with (newKey)
                degreePos = 0;
            
            with (squid)
                instance_destroy();
        }
    }
    
    event_inherited();
    
    if (deltaX == 0 && deltaY == 0)
    {
        stopTimer++;
        
        if (stopTimer >= 4)
        {
            instance_create(x, y, o21_BeachBallMarker);
            instance_destroy();
            exit;
        }
    }
    
    if (y > o21_Game.LEVEL_BOTTOM)
    {
        var marker = instance_create(x, y, o21_BeachBallMarker);
        
        with (marker)
            timer = 0;
        
        instance_destroy();
        exit;
    }
    
    with (o21_Waldorf)
    {
        if (point_distance(holdX, holdY, other.x, other.y) >= 96)
            disableWaldorf = false;
    }
    
    if (verify(bounceID))
    {
        scrSfx(o21_Game.soundBump, 58);
        scrFX(s21_Pow, 0.5, round((x + bounceID.x) / 2), round((y + bounceID.y) / 2));
    }
    
    if (onGround && deltaY > 0)
    {
        if (deltaX > SKID_LIMIT)
            deltaX = SKID_LIMIT;
        else if (deltaX < -SKID_LIMIT)
            deltaX = -SKID_LIMIT;
    }
    
    if (o21_Game.windDirection != 0 && !onGround)
        scrJPlat_Accelerate(id, o21_Game.WIND_STRENGTH, 0, o21_Game.windDirection, 1);
    
    if (deltaX > SPEED_LIMIT)
        deltaX = SPEED_LIMIT;
    else if (deltaX < -SPEED_LIMIT)
        deltaX = -SPEED_LIMIT;
    
    if (deltaY < (-MAX_JUMP_STRENGTH - 1))
        deltaY = -MAX_JUMP_STRENGTH - 1;
    
    if (bounceX || bounceY || touchLeft || touchRight || onGround)
        exit;
}
