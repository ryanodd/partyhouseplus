depth = -201;
scrInputClear();
SCENE_EYESPY = 0;
SCENE_ALIENS = 1;
SCENE_DROPS = 2;
SCENE_DUEL = 3;
SCENE_STRIKE = 4;
SCENE_DEFEND = 5;
SCENE_MUGS = 6;
SCENE_SEARCH = 7;
SCENE_FIND = 8;
SCENE_STEP = 9;
SCENE_HEARTS = 10;
scene = SCENE_EYESPY;
sceneState = 0;
varA = 0;
varB = 0;
varC = 0;
playerState = 0;
playerTimerMax = 4;
playerTimer = 0;
playerToggle = false;
enemyState = 0;
enemyToggle = false;
enemyToggleTimerMax = 20;
enemyToggleTimer = enemyToggleTimerMax;
enemyTimerMax = 4;
enemyTimer = enemyTimerMax;
sceneTimerMax = 60;
sceneTimer = sceneTimerMax;
gameTimerMax = 3600;
gameTimer = gameTimerMax;
px = x;
py = y;
ex = x;
ey = y;

for (var i = 0; i < 4; i++)
{
    pmug[i] = rand(0, 5);
    emug[i] = rand(0, 5);
}

for (var j = 0; j < 4; j++)
{
    for (var i = 0; i < 6; i++)
        grid[i + (j * 6)] = 0;
}

centerX = x + 24;
centerY = y + 8;
width = 48;
height = 32;
ulx = x;
uly = y;
urx = (x + width) - 4;
ury = y;
dlx = x;
dly = (y + height) - 4;
drx = (x + width) - 4;
dry = (y + height) - 4;
