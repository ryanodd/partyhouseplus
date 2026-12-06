if (subState == 0)
{
    subState++;
    inDungeon = false;
    var doorX = o48_Entrance.x + 16;
    var doorY = o48_Entrance.y + 40;
    var doorH = o48_Entrance.xPos;
    var doorK = o48_Entrance.yPos;
    pX = doorH;
    pY = doorK;
    scr48_PositionScreen(doorH, doorK);
    
    if (verify(o48_Spaceman))
        o48_Spaceman.x = doorX;
    
    o48_Spaceman.y = doorY;
    o48_Spaceman.aX = o48_Spaceman.x;
    o48_Spaceman.aY = o48_Spaceman.y;
    o48_Spaceman.moveDirection = DOWN;
    o48_Spaceman.faceDirection = DOWN;
    
    with (o48_Spaceman)
    {
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
    }
    
    with (o48__Enemy)
        disabled = true;
    
    with (o48__Projectile)
    {
        if (object_index == o48_Boomerang)
        {
            if (verify(o48_Spaceman))
            {
                x = o48_Spaceman.x;
                y = o48_Spaceman.y;
                visible = false;
                mute(other.soundBoomerang);
            }
        }
        else
        {
            instance_destroy();
        }
    }
    
    with (o48__Drop)
        instance_destroy();
    
    scr48_SetVisibility();
    scrTransition(7, 128, 0, -1, true);
}

if (subState == 1)
{
    if (scrTransitionDone())
    {
        scrBGM(bgm48_overworld);
        futureState = STATE_PLAY;
        
        with (o48_Spaceman)
        {
            disableMovement = false;
            
            repeat (2)
            {
                var enemy = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom, o48__Enemy, false, true);
                
                with (enemy)
                    instance_destroy();
            }
        }
        
        with (o48__Enemy)
        {
            disabled = false;
            pauseTimer = 48;
            deltaX = 0;
            deltaY = 0;
        }
    }
}
