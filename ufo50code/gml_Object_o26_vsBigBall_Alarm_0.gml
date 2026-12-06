timer--;

if (timer > 0)
{
    if (player == 0)
    {
        with (o26__Game)
            scrSfx(soundVersusTimer, 80);
    }
}
else
{
    with (o26__Game)
    {
        if (stateBGM == 0)
        {
            scrBGM(bgm26_boss);
            stateBGM = 1;
        }
    }
    
    if (player == 0)
    {
        with (instance_create(x, y, o26_Player1))
            state = 0;
    }
    else
    {
        with (instance_create(x, y, o26_Player2))
        {
            player = 1;
            faceLeft = true;
            state = 0;
        }
    }
    
    var obj = instance_create(x, y, o26_BigBallTop);
    obj.vspeed = -4;
    obj.visible = visible;
    obj = instance_create(x, y, o26_BigBallBottom);
    obj.vspeed = 4;
    obj.visible = visible;
    instance_destroy();
}

alarm[0] = 60;
