if (!gameOver && myScore >= o26__Game.vsScoreMax)
{
    with (o26__Game)
    {
        muteBGM();
        stateBGM = 0;
        scrSfx(soundExtendGet, 80);
    }
    
    gameOver = true;
    
    repeat (4)
        instance_create((x - 24) + rand(0, 64), camera_get_view_y(view_get_camera(0)), o26_fxConfetti);
    
    alarm[0] = 480;
}
