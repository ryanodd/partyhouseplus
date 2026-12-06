with (o26__Player)
{
    event_user(6);
    state = 99;
}

with (o26_SoccerBall)
{
    player = -4;
    
    if (x < (camera_get_view_x(view_get_camera(0)) + 384))
    {
        with (o26_SoccerCol)
            instance_destroy();
        
        instance_destroy();
    }
}

with (o26__cFood)
    instance_destroy();

state = -2;

if (world == 3)
{
    with (o26__Player)
        o26__Game.highscoreEntry[player] = myScore;
    
    var pscore = max(highscoreEntry[0], highscoreEntry[1]);
    
    if (pscore >= cherryGoal)
    {
        scrWin(global.CHERRY_WIN);
        cherryWin = true;
    }
    else
    {
        scrWin(global.GOLD_WIN);
    }
    
    with (oGame)
        fadeOut = true;
    
    scrSaveGame(0);
    state = 100;
}
else
{
    bigBallReady = 0;
    
    if (charsel == 0)
    {
        instance_create(o26_Player1.x, o26_Player1.y - 256, o26_BigBallTop);
        instance_create(o26_Player1.x, o26_Player1.y + 256, o26_BigBallBottom);
        
        if (o26_Player1.dead)
        {
            with (o26_BigBallTop)
                visible = false;
            
            with (o26_BigBallBottom)
                visible = false;
        }
    }
    
    if (numPlayers == 2 || charsel == 1)
    {
        obj = instance_create(o26_Player2.x, o26_Player2.y - 256, o26_BigBallTop);
        obj.player = 1;
        
        if (o26_Player2.dead)
        {
            with (obj)
                visible = false;
        }
        
        obj = instance_create(o26_Player2.x, o26_Player2.y + 256, o26_BigBallBottom);
        obj.player = 1;
        
        if (o26_Player2.dead)
        {
            with (obj)
                visible = false;
        }
    }
}
