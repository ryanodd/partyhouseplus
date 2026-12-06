if (vspeed > 0 && other.player == player)
{
    with (o26__Game)
        scrSfx(soundBigBallClose, 50);
    
    if (visible)
    {
        obj = instance_create(x, y, oFX_StarRotate);
        obj.hspeed = -5;
        obj = instance_create(x, y, oFX_StarRotate);
        obj.hspeed = 5;
    }
    
    obj = instance_create(floor(x), floor(y), o26_BigBall);
    obj.player = player;
    obj.visible = visible;
    o26__Game.endOfLevel = false;
    
    if (player == 0)
    {
        with (o26_Player1)
            visible = false;
    }
    else
    {
        obj.endX = 352;
        
        with (o26_Player2)
            visible = false;
    }
    
    with (other)
        instance_destroy();
    
    instance_destroy();
}
