if (keyboard_check_pressed(ord("1")))
{
    with (o26__Enemy)
        instance_destroy();
    
    debugOn = true;
    jumpLevels = 1;
}

if (keyboard_check_pressed(ord("2")))
{
    with (o26__Enemy)
        instance_destroy();
    
    debugOn = true;
    jumpLevels = 5;
}

if (keyboard_check_pressed(ord("3")))
{
    with (o26__Enemy)
        instance_destroy();
    
    debugOn = true;
    jumpLevels = 10;
}

if (keyboard_check_pressed(ord("4")))
{
    with (o26_eTennieBoss)
        hp = 0;
    
    with (o26_eRunnerBoss)
        hp = 0;
    
    with (o26_eHockeyBoss)
        hp = 0;
    
    with (o26_eGoalBoss)
        hp = 0;
    
    with (o26_eFootballBoss)
        hp = 0;
}

if (keyboard_check_pressed(ord("5")))
{
    cherryWin = true;
    
    with (o26__Player)
    {
        if (myScore < 10000)
            myScore = 9900;
        else if (myScore < 25000)
            myScore = 24900;
        else if (myScore < 50000)
            myScore = 49900;
        else if (myScore < 75000)
            myScore = 74900;
        else if (myScore < 100000)
            myScore = 99900;
    }
}

if (keyboard_check_pressed(ord("6")))
{
    oGame.fadeOut = true;
    state = 100;
}

if (keyboard_check_pressed(ord("7")))
{
    with (o26_Timer)
    {
        if (active)
            time = 1;
    }
}

if (keyboard_check_pressed(ord("8")))
{
    with (o26_Timer)
    {
        if (active)
            time = 99;
    }
}
