scrInputClear();
depth = -100;
EVENT_SCORE_POINT = 0;
EVENT_AUDIO_SETUP = 1;
MAP_WIDTH = 7;
MAP_HEIGHT = 12;
var n = 0;
ROW_GENERATE_EMPTY = n++;
ROW_GENERATE_NORMAL = n++;
n = 0;
ROW_TYPE_NORMAL = n++;
ROW_TYPE_CHASM = n++;
state = 0;
step = 0;
t = 0;
t3 = 2;
sec = 0;
prize = 0;
tPrize = 0;
coinCount = 0;
coinFlash = 0;
prizePool = 0;
tResults = 0;
tUfo = 120;
rowOddEven = 0;
latestRowType = -1;
ufoSpawn = 0;
gardenGoalTrig = false;
xPathCheck[0] = 3;
yPathCheck[0] = MAP_HEIGHT;

for (var i = 0; i < MAP_WIDTH; i++)
{
    for (var j = 0; j < MAP_HEIGHT; j++)
    {
        levelMap[i][j] = 0;
        levelPath[i][j] = 0;
    }
}

for (var i = 11; i >= 0; i--)
{
    var _rowGenerate;
    
    if (i < 6)
        _rowGenerate = ROW_GENERATE_NORMAL;
    else
        _rowGenerate = ROW_GENERATE_EMPTY;
    
    latestRowType = scr31_mgRow(i, _rowGenerate);
}

if (global.numPlayers == 1)
{
    var p = instance_create(48, 144, o31_mgPlayer);
    p.nPlayer = 0;
    players = 1;
}
else
{
    var p = instance_create(32, 144, o31_mgPlayer);
    p.nPlayer = 0;
    p = instance_create(64, 144, o31_mgPlayer);
    p.nPlayer = 1;
    p.sprite_index = s31_mgPlayerB;
    players = 2;
}

instance_create(x, y, o31_mgShadow);
level[0] = rm31_Elfazar_lv1;
level[1] = rm31_Elfazar_lv2;
level[2] = rm31_Elfazar_lv3;
level[3] = rm31_Elfazar_lv4;
level[4] = rm31_Elfazar_lv5;
event_user(EVENT_AUDIO_SETUP);
