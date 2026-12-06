if (state == 100)
{
    if (oGame.fadeIn)
    {
        with (o26__Player)
            instance_destroy();
        
        state = 101;
        set_view(3456, 1568);
        scrDeactivateOutsideView(0, 0);
        instance_create(3624, 1640, o26_eTennieBoss);
        var _runner = instance_create(3672, 1640, o26_eRunnerBoss);
        _runner.faceLeft = true;
        _runner.image_speed = 0;
        instance_create(3720, 1640, o26_eHockeyBoss);
        _football = instance_create(3768, 1640, o26_eFootballBoss);
        _football.image_speed = 0;
        _football.image_index = 0;
        
        with (o26_cutP1)
        {
            sprite_index = s26_pBoyTalk;
            image_speed = 0.1;
        }
        
        with (o26_cutP2)
        {
            sprite_index = s26_pGirlTalk;
            image_speed = 0.1;
        }
    }
}
else if (state == 101)
{
    if (!oGame.fadeIn)
    {
        var _box = scrDrawTextBoxExSplit(0, 160, 368, 48, -1000, scrString("end_1"), 42, 2);
        _box.soundText = soundTextLoop;
        state += 1;
    }
}
else if (state == 102)
{
    if (!instance_exists(oTextBox))
    {
        var _box = scrDrawTextBoxOpenedExSplit(0, 160, 368, 48, -1000, scrString("end_2"), 42, 2);
        _box.soundText = soundTextLoop;
        state += 1;
    }
}
else if (state == 103)
{
    if (!instance_exists(oTextBox))
    {
        var _box = scrDrawTextBoxOpenedExSplit(0, 160, 368, 48, -1000, scrString("end_3"), 42, 2);
        _box.soundText = soundTextLoop;
        state += 1;
        
        with (o26_cutP1)
            sprite_index = s26_pBoyStand;
        
        with (o26_cutP2)
            sprite_index = s26_pGirlStand;
        
        with (o26_eRunnerBoss)
            image_speed = 0.1;
        
        with (o26_eFootballBoss)
            image_speed = 0.1;
        
        with (o26_eTennieBoss)
        {
            sprite_index = s26_eTennieHop;
            image_speed = 0.1;
        }
        
        with (o26_eHockeyBoss)
        {
            sprite_index = s26_eHockeyHop;
            image_speed = 0.1;
        }
    }
}
else if (state == 104)
{
    if (!instance_exists(oTextBox))
    {
        oGame.fadeOut = true;
        state += 1;
    }
}
else if (state == 105)
{
    if (oGame.fadeIn)
    {
        scrBGM(bgm26_end);
        stateBGM = 9;
        state += 1;
        set_yview(camera_get_view_y(view_get_camera(0)) - 448);
        scrDeactivateOutsideView(0, 0);
        alarm[8] = 240;
    }
}
else if (state == 106)
{
    if (cherryWin)
    {
        if ((creditsY % 2) == 0)
            instance_create(rand(camera_get_view_x(view_get_camera(0)), camera_get_view_x(view_get_camera(0)) + 384), camera_get_view_y(view_get_camera(0)), o26_fxConfetti);
    }
    
    if (creditsY <= -70)
    {
        state = 107;
        miscCount = 60;
    }
}
else if (state == 107)
{
    if (miscCount > 0)
    {
        miscCount--;
    }
    else
    {
        scrGetInput(0);
        
        if (fire2pressed)
        {
            scrHighscore(global.currGameID, highscoreEntry[0], highscoreEntry[1]);
            scrExitToTitleScreen();
        }
    }
}
