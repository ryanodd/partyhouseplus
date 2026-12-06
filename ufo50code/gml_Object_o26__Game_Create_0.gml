depth = 10;
scrInputClear();
scrLoadGame();
scrRandomize(99);
cherryGoal = 150000;
cherryWin = false;
world = 0;
level = 0;
dispLevelCount = 0;
dispLevelCountMax = 120;
timerScore = 0;
timerScoreCountMax = 60;
timerScoreCount = timerScoreCountMax;
desserts = 0;
cheatVersus = false;
vsScoreMax = 10;

if (global.cheatID == 1)
{
    cheatVersus = true;
    vsScoreMax = 10;
}

if (global.cheatID == 2)
{
    cheatVersus = true;
    vsScoreMax = 50;
}

state = -10;
event_user(0);
debugOn = false;
debugTimerX = 0;
debugTimerY = 0;
jumpLevels = 1;
endOfLevel = false;
endWorld = false;
bigBallReady = 0;
numPlayers = global.numPlayers;
highscoreEntry[0] = -1;
highscoreEntry[1] = -1;
charsel = 0;
endX = 0;
creditsY = 216;

if (cheatVersus)
{
    state = 0;
    set_view(1152, 672);
    instance_create(1184, 864, o26_vsBigBall);
    var p2Ball = instance_create(1504, 864, o26_vsBigBall);
    p2Ball.player = 1;
    instance_create(1344, 776, o26_SoccerBall);
    scrDeactivateOutsideView(96, 0);
}
else if (numPlayers == 2)
{
    scrDeactivateOutsideView(0, 96);
    miscCount = 30;
    state = -8;
}
else
{
    set_view(1920, 224);
    scrDeactivateOutsideView(0, 0);
}

scr26_AttractMode();
